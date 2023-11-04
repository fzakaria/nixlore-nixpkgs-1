From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: run-test-emulator create an AVD in a wrong directory
Date: Sat, 04 Nov 2023 15:50:35 +0000
Message-ID: <265479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265479
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When you run
```
run-test-emulator& 
```
it creates an AVD named `device` if it doesn't exist. The problem is that it creates is in a wrong directory!

### Steps To Reproduce
Assume
```nix
{
  description = "Android Development";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/23.05";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };
        android = {
          versions = {
            platformTools = "33.0.3";
            buildTools = [
              "33.0.0"
            ];
            cmdLine = "9.0";
            emulator = "32.1.12";
          };

          platforms = [ "33" ];
          abis = [ "x86" "x86_64" ]; # "armeabi-v7a" "arm64-v8a"
          extras = [ "extras;google;gcm" ];
        };

        sdkArgs = {
          platformToolsVersion = android.versions.platformTools;
          buildToolsVersions = android.versions.buildTools;
          includeEmulator = true;
          emulatorVersion = android.versions.emulator;
          platformVersions = android.platforms;
          includeSources = true;
          includeSystemImages = true;
          systemImageTypes = [ "google_apis_playstore" ];
          abiVersions = android.abis;
          cmdLineToolsVersion = android.versions.cmdLine;
          useGoogleAPIs = false;
          extraLicenses = [
            "android-sdk-preview-license"
            "android-googletv-license"
            "android-sdk-arm-dbt-license"
            "google-gdk-license"
            "intel-android-extra-license"
            "intel-android-sysimage-license"
            "mips-android-sysimage-license"
          ];
        };

        androidComposition = pkgs.androidenv.composeAndroidPackages sdkArgs;
        androidSdk = androidComposition.androidsdk;
        # For example if you want to keep the AVD instances
        androidUserHome = "/home/hadi/.android";

        androidEmulator = pkgs.androidenv.emulateApp {
          name = "emulate-android-nix";
          platformVersion = "33";
          abiVersion = "x86_64";
          systemImageType = "google_apis_playstore";
          androidUserHome = androidUserHome;
          sdkExtraArgs = sdkArgs;

        };
      in
      {
        devShell =
          with pkgs; mkShell rec {
            ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
            LD_LIBRARY_PATH = "${pkgs.libglvnd}/lib";
            buildInputs = [
              androidSdk
              androidEmulator
              jdk17
              android-studio
            ];
          };
      });
}
```
then run
```bash
nix develop
```
and then
```bash
run-test-emulator &
```
close the created and launched emulator, and now open the Android Studio to see the problem
```bash
android-studio &
```
then open the "Device Manager" to see
![Screenshot from 2023-11-04 11-41-48](https://github.com/NixOS/nixpkgs/assets/5190539/5ec8c0e8-e5ba-4cb8-81f7-a2573cd13648)


### Expected behavior
No corrupted file in Android Studio!

### Additional context
I'll create a PR soon.

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.05 (Stoat), 23.05.4407.80c1aab72515`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(hadi): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265479
