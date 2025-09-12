@echo off

REM ====== CLEAN ======
echo Cleaning old class files...
rmdir /s /q bin
mkdir bin

REM ====== COMPILE ======
echo Compiling Java files...
javac -cp ".;lib/*" -d bin ^
    src/RestaurantProject/model/*.java ^
    src/RestaurantProject/util/RestaurantConstants.java ^
    src/RestaurantProject/repository/*.java ^
    src/RestaurantProject/service/*.java
    @REM src/RestaurantProject/Main.java

IF %ERRORLEVEL% NEQ 0 (
    echo Compilation failed!
    exit /b %ERRORLEVEL%
)

@REM REM ====== RUN ======
@REM echo Running Main class...
@REM java -cp "bin;lib\*;resources" RestaurantProject.Main


REM ====== CREATE JAR ======
echo Creating JAR file...
jar cf restaurant-lib.jar -C bin .

IF %ERRORLEVEL% EQU 0 (
    echo JAR created successfully: restaurant-lib.jar
) else (
    echo Failed to create JAR.
)
