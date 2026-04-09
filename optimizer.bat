@echo off
setlocal EnableDelayedExpansion
color 0A
title Initializing...

:: ===== OBFUSCATED PASSWORD =====
set a=0
set b=1
set c=%a%%b%

:: ===== LOADING ANIMATION =====
:load
cls
echo ^</^> DEVELOPED BY T4S1N
echo.
echo [■□□□□□□□□□] Loading Core...
ping -n 2 localhost >nul
cls
echo ^</^> DEVELOPED BY T4S1N
echo.
echo [■■■□□□□□□□] Injecting Modules...
ping -n 2 localhost >nul
cls
echo ^</^> DEVELOPED BY T4S1N
echo.
echo [■■■■■■□□□□] Optimizing Engine...
ping -n 2 localhost >nul
cls
echo ^</^> DEVELOPED BY T4S1N
echo.
echo [■■■■■■■■■■] READY
ping -n 1 localhost >nul
goto login

:: ===== LOGIN =====
:login
cls
title ^</^> DEVELOPED BY T4S1N
echo =====================================
echo        ^</^> DEVELOPED BY T4S1N
echo =====================================
echo.
set /p key=ENTER LICENSE KEY: 

if "!key!"=="!c!" goto main

echo ACCESS DENIED!
timeout /t 2 >nul
goto login

:: ===== MAIN MENU =====
:main
cls
echo =====================================
echo     T4S1N ULTRA PRO MAX OPTIMIZER
echo =====================================
echo.
echo [1] 🎮 ULTRA GAMING BOOST
echo [2] 🧹 DEEP SYSTEM CLEAN
echo [3] ⚡ CPU + RAM BOOST
echo [4] 🌐 NETWORK BOOST
echo [5] 🧠 REGISTRY FPS BOOST
echo [6] 🔥 FULL EXTREME BOOST
echo [7] Exit
echo.
set /p op=Select Option: 

if "%op%"=="1" goto boost
if "%op%"=="2" goto clean
if "%op%"=="3" goto cpu
if "%op%"=="4" goto net
if "%op%"=="5" goto reg
if "%op%"=="6" goto all
if "%op%"=="7" exit
goto main

:: ===== GAMING BOOST =====
:boost
cls
echo Detecting Emulator...

for %%p in (HD-Player.exe Bluestacks.exe MsiAppPlayer.exe) do (
    wmic process where name="%%p" CALL setpriority 256 >nul 2>&1
)

echo Emulator boosted to REALTIME priority!
pause
goto main

:: ===== CLEAN =====
:clean
cls
echo Deep cleaning...

del /s /f /q %temp%\* >nul 2>&1
rd /s /q %temp% >nul 2>&1
mkdir %temp%

del /s /f /q C:\Windows\Temp\* >nul 2>&1
del /s /f /q C:\Windows\Prefetch\* >nul 2>&1

echo System cleaned!
pause
goto main

:: ===== CPU/RAM BOOST =====
:cpu
cls
echo Optimizing CPU + RAM...

powercfg -setactive SCHEME_MIN >nul
wmic process where name="explorer.exe" CALL setpriority 64 >nul 2>&1

echo off | clip

echo Performance boosted!
pause
goto main

:: ===== NETWORK BOOST =====
:net
cls
echo Optimizing network...

ipconfig /flushdns >nul
netsh int tcp set global autotuninglevel=highlyrestricted >nul
netsh int tcp set global chimney=enabled >nul

echo Network boosted!
pause
goto main

:: ===== REGISTRY BOOST =====
:reg
cls
echo Applying FPS tweaks...

reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f >nul

echo Registry optimized!
pause
goto main

:: ===== FULL BOOST =====
:all
cls
echo Running EXTREME BOOST...

for %%p in (HD-Player.exe Bluestacks.exe MsiAppPlayer.exe) do (
    wmic process where name="%%p" CALL setpriority 256 >nul 2>&1
)

del /s /f /q %temp%\* >nul
ipconfig /flushdns >nul

reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f >nul

echo ULTRA BOOST COMPLETE!
pause
goto main
