From: "maximoffua" <maximoffua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Mon, 12 May 2025 10:58:11 +0000
Message-ID: <395096.c2872059294@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2872059294
X-GitHub-Login: maximoffua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also another workaround, if anybody interested. Because I need Android SDK 35, I have to use gradle 8.10. To make Flutter working, I just copy flutter-sdk-links derivation into writable directory (it contains mostly symlinks) and set `FLUTTER_ROOT` & `DART_ROOT`.

Below you can find a [devenv.sh](https://devenv.sh) setup for the project, but it can be easily rewritten into `mkShell`. Just put script from `flutterInstall` into `enterShell` like following:
```
  enterShell = ''
    ${flutterInstall}
  '';
```
  My devenv shell configuration
Configure nix shell in `devenv.nix`:

`flutterMod` is the target path, where Flutter SDK will be installed to.
`flutterInstall` is the script which copies derivation and replaces `flutter` command wrapper to make everything work.

  ```nix
  # devenv.nix
  { pkgs, lib, config, inputs, ... }: let
    android-sdk = inputs.android.sdk.${pkgs.stdenv.system} (sdk: with sdk; [
      cmdline-tools-latest
      platform-tools
      build-tools-34-0-0
      build-tools-36-0-0
      platforms-android-31
      platforms-android-34
      platforms-android-35
      # ndk-26-3-11579264
      ndk-27-0-12077973
      cmake-3-22-1
      # emulator
      # system-images-android-36-google-apis-x86-64
      # system-images-android-35-default-x86-64
      # system-images-android-35-google-apis-x86-64
    ]);
    flutter = pkgs.flutter;
    flutterMod = "${config.devenv.state}/flutter";
  
    # dirty hack to make Flutter SDK modifiable
    # see https://github.com/NixOS/nixpkgs/issues/395096
    flutterInstall = ''
      target=${flutterMod}
      if test -d $target/bin; then
        exit 0
        # rm -rf $target
      fi
      mkdir $target
      cp -rvd ${flutter}/* ${flutter}/.* $target
      chmod u+wX -R $target
      rm $target/bin/flutter
      ln -rs $target/bin/.flutter-wrapped $target/bin/flutter
      ln -sf $(readlink -f ${flutter}/bin/dart) $target/bin/dart
    '';
  in {
    dotenv.enable = true;
  
    packages = [
      android-sdk
      flutter
    ];
  
    languages.java = {
      enable = true;
      jdk.package = pkgs.jdk17;
      gradle.enable = true;
    };
    # languages.dart.enable = true;
  
    env = rec {
      # These are provided with android-sdk derivation
      # ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
      # ANDROID_NDK_ROOT = "${androidSdk}/libexec/android-sdk/ndk-bundle";
      CHROME_EXECUTABLE = lib.getExe pkgs.chromium;
      ANDROID_AVD_HOME = "${ANDROID_USER_HOME}/avd";
      ANDROID_USER_HOME = "${config.devenv.state}/android";
      FLUTTER_ROOT = flutterMod;
      DART_ROOT = "${FLUTTER_ROOT}/bin/cache/dart-sdk";
      GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${android-sdk}/share/android-sdk/build-tools/36.0.0/aapt2";
    };
  
    tasks."flutter-sdk:install".exec = flutterInstall;
  }
  
  ```
  And flake inputs in `devenv.yaml`:

  ```yaml
  # yaml-language-server: $schema=https://devenv.sh/devenv.schema.json
  allowUnfree: true
  inputs:
    nixpkgs:
      url: github:NixOS/nixpkgs/nixos-unstable
    android:
      url: github:tadfisher/android-nixpkgs/stable
      inputs:
        nixpkgs:
          follow: nixpkgs
  ```
