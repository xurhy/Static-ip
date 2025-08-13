@ECHO off
cls

:start
ECHO.
ECHO Type the number below for which action you want to perform:
ECHO.
ECHO 1. Manually Set Static IP Address for Local Area Connection
ECHO 2. Manually Set Static IP Address for Local Area Connection 2
ECHO 3. Manually Set Static IP Address for Local Area Connection 3
ECHO 4. Obtain an IP address automatically for Local Area Connection
ECHO 5. Obtain an IP address automatically for Local Area Connection 2
ECHO 6. Obtain an IP address automatically for Local Area Connection 3
ECHO 7. Exit
ECHO.
set choice=
set /p choice=What would you like to do?: 
if not '%choice%'=='' set choice=%choice:~0,1%
if '%choice%'=='1' goto con1
if '%choice%'=='2' goto con2
if '%choice%'=='3' goto con3
if '%choice%'=='4' goto autosearch1
if '%choice%'=='5' goto autosearch2
if '%choice%'=='6' goto autosearch3
if '%choice%'=='7' goto end
ECHO "%choice%" is not valid, try again
ECHO.
goto start

:con1
ECHO Manually setting static IP address for Local Area Connection
netsh interface ip set address "Local Area Connection" static 192.168.0.25 255.255.255.0 192.168.0.1 1
goto end

:con2
ECHO Manually setting static IP address for Local Area Connection 2
netsh interface ip set address "Local Area Connection 2" static 192.168.0.25 255.255.255.0 192.168.0.1 1
goto end

:con3
ECHO Manually setting static IP address for Local Area Connection 3
netsh interface ip set address "Local Area Connection 3" static 192.168.0.25 255.255.255.0 192.168.0.1 1
goto end

:autosearch1
ECHO Obtaining IP Address automatically for Local Area Connection
ipconfig /renew "Local Area Connection"
goto end

:autosearch2
ECHO Obtaining IP Address automatically for Local Area Connection 2
ipconfig /renew "Local Area Connection 2"
goto end

:autosearch3
ECHO Obtaining IP Address automatically for Local Area Connection 3
ipconfig /renew "Local Area Connection 3"
goto end

:bye
ECHO BYE
goto end

:end