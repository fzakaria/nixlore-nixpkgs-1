From: "goodmartian" <goodmartian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Mon, 12 May 2025 14:02:39 +0000
Message-ID: <395096.c2872703836@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2872703836
X-GitHub-Login: goodmartian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to solve the problem by moving android-sdk and flutter to the home directory

```
{ pkgs, config, lib, ... }:

let
  androidApiLevel = "35";
  buildToolsVersion = "35.0.0";

  androidEnv = pkgs.androidenv.override { licenseAccepted = true; };
  androidComposition = androidEnv.composeAndroidPackages {
    buildToolsVersions = [ buildToolsVersion ];
    platformVersions = [ androidApiLevel ];

    includeSystemImages = true;
    systemImageTypes = [ "google_apis_playstore" ];
    abiVersions = [ "x86_64" ];

    includeEmulator = true;

    extraLicenses = [
      "android-googletv-license"
      "android-sdk-arm-dbt-license"
      "android-sdk-license"
      "android-sdk-preview-license"
      "google-gdk-license"
      "intel-android-extra-license"
      "intel-android-sysimage-license"
      "mips-android-sysimage-license"
    ];
  };

  androidSdk = androidComposition.androidsdk;

  # Using JDK 17
  javaHome = pkgs.jdk17;

  # Path to user's home directory
  homeDir = config.home.homeDirectory;

  # Paths for storing tool data
  androidSdkPath = "${homeDir}/Android/Sdk";
  androidUserHome = "${homeDir}/.android";
  androidAvdHome = "${androidUserHome}/avd";
  flutterSdkPath = "${homeDir}/Android/flutter";
  gradleUserHome = "${homeDir}/.gradle";
  pubCache = "${config.xdg.cacheHome or "${homeDir}/.cache"}/dart/pub";

in
{
  # Packages to be installed
  home.packages = with pkgs; [
    flutter
    javaHome
    androidSdk
    gradle
    chromium
    android-studio
  ];

  # Environment variables
  home.sessionVariables = {
    ANDROID_SDK_ROOT = androidSdkPath;
    ANDROID_HOME = androidSdkPath;
    ANDROID_AVD_HOME = androidAvdHome;
    ANDROID_USER_HOME = androidUserHome;
    JAVA_HOME = "${javaHome}";
    GRADLE_USER_HOME = gradleUserHome;
    CHROME_EXECUTABLE = "${pkgs.chromium}/bin/chromium";
    PUB_CACHE = pubCache;
    FLUTTER_ROOT = flutterSdkPath;
  };

  # Add executable paths to PATH
  home.sessionPath = [
    "${homeDir}/.local/bin"
    "${flutterSdkPath}/bin"
    "${pubCache}/bin"
    "${androidSdkPath}/platform-tools"
    "${androidSdkPath}/emulator"
    "${androidSdkPath}/cmdline-tools/latest/bin"
    "${androidSdkPath}/tools/bin"
  ];

  # Activation script for SDK setup
  home.activation.setupAndroidSdk = lib.hm.dag.entryAfter ["writeBoundary"] ''
    # Create Android SDK directory if it doesn't exist
    if [ ! -d "${androidSdkPath}" ]; then
      $DRY_RUN_CMD mkdir -p "${androidSdkPath}"
      $DRY_RUN_CMD cp -r ${androidSdk}/libexec/android-sdk/* "${androidSdkPath}/"
      $DRY_RUN_CMD chmod -R u+w "${androidSdkPath}"
    fi

    # Flutter SDK setup
    if [ ! -d "${flutterSdkPath}" ]; then
      echo "Setting up Flutter SDK..."
      $DRY_RUN_CMD mkdir -p "${flutterSdkPath}"
      $DRY_RUN_CMD cp -r ${pkgs.flutter}/* "${flutterSdkPath}/"
      $DRY_RUN_CMD chmod -R u+w "${flutterSdkPath}"
    fi

    # Create required directories
    $DRY_RUN_CMD mkdir -p "${androidUserHome}"
    $DRY_RUN_CMD mkdir -p "${androidAvdHome}"
    $DRY_RUN_CMD mkdir -p "${gradleUserHome}"
    $DRY_RUN_CMD mkdir -p "${pubCache}"
    $DRY_RUN_CMD mkdir -p "${homeDir}/.local/bin"

    # Create repositories file if it doesn't exist
    if [ ! -f "${androidUserHome}/repositories.cfg" ]; then
      $DRY_RUN_CMD touch "${androidUserHome}/repositories.cfg"
    fi
  '';

  # Shell aliases for convenience
  home.shellAliases = {
    flutter-setup-android = ''
      if [ -d ./android ]; then
        echo "sdk.dir=${androidSdkPath}" > ./android/local.properties
        echo "flutter.sdk=${flutterSdkPath}" >> ./android/local.properties
        echo "local.properties generated for Android project"
      else
        echo "No android directory found in current path"
      fi
    '';
  };

  # Flutter configuration file
  home.file.".flutter_settings".text = ''
    {
      "android-sdk": "${androidSdkPath}",
      "enable-linux-desktop": true
    }
  '';
}
```
