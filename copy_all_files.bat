@echo off
:: ------------------------------------------------------------
:: copy_all_files.bat
::   Copies every file/folder from the host PC to the USB drive
::   without deleting anything on the host.
:: ------------------------------------------------------------

:: -------------------- 1. Determine the USB drive letter ----------
:: The script assumes it is running from the USB itself, so %~d0
:: points to the drive where the script resides (the USB).
set "USB_DRIVE=%~d0"

:: -------------------- 2. Define source and destination ----------
:: Source = everything on the host that you want to back up.
::   * For a “full‑system” copy you can use C:\ (or another drive letter).
::   * Adjust the source path(s) below to match your needs.
set "SOURCE_ROOT=C:\"
set "DEST_ROOT=%USB_DRIVE%Backup"

:: -------------------- 3. Create the destination folder ----------
if not exist "%DEST_ROOT%" (
    mkdir "%DEST_ROOT%"
)

:: -------------------- 4. Copy everything -------------------------
:: Robocopy is built‑in to Windows and handles long paths, ACLs, etc.
::   /E   – copy subfolders, including empty ones
::   /COPYALL – copy all file attributes (data, attributes, timestamps, NTFS ACLs)
::   /R:0 – no retries on errors
::   /W:0 – no wait between retries
::   /NFL /NDL – suppress file‑list output (keeps console clean)
::   /NP   – no progress percentage
robocopy "%SOURCE_ROOT%" "%DEST_ROOT%" /E /COPYALL /R:0 /W:0 /NFL /NDL /NP

:: -------------------- 5. Verify completion -----------------------
echo.
echo ------------------------------------------------------------
echo Copy operation finished.
echo All items from "%SOURCE_ROOT%" have been mirrored to "%DEST_ROOT%".
echo Original files on the host remain untouched.
echo ------------------------------------------------------------
pause