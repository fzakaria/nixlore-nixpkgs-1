From: "rafaeloledo" <rafaeloledo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Sat, 29 Mar 2025 18:45:42 +0000
Message-ID: <341147.c2764054705@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2764054705
X-GitHub-Login: rafaeloledo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hakan-demirli here i don't even need separated `gtk3` on my Hyprland. I was able to run with both mkShell and buildFHSEnv. I spent about 2 days fiddling Flutter and the main problem is what you described. You don't need to do `rm -rf build/` . `flutter clean` will remove it and the other cache folders.

The deps not listed in the standard wiki shell are somewhat already detected globally and successfully used or installed by `flutter run`.

I recommend always reading the verbose output, you can see things like if the program encountered dependencies on the system or not.

Making a dev shell with a ton of dependencies like `pkg-config` is a bit hacky since the philosophy is to not be `Docker`. Overriding `critical` ones is the goal for me.
```nix
# nix-channel --add https://tadfisher.github.io/android-nixpkgs android-nixpkgs
# nix-channel --update android-nixpkgs

{ pkgs ? import <nixpkgs> {} }:

let
  pinnedJDK = pkgs.jdk23;
  android-nixpkgs = pkgs.callPackage <android-nixpkgs> {
    channel = "stable";
  };
  android-sdk = android-nixpkgs.sdk (sdkPkgs: with sdkPkgs; [
    cmdline-tools-latest
    build-tools-33-0-0
    platform-tools
    platforms-android-33
  ]);
in

(pkgs.buildFHSEnv {
  name = "flutter-env";

  targetPkgs = pkgs: ([
    pinnedJDK
    android-sdk

    pkgs.flutter
    pkgs.dart
  ]); 

  runScript = "fish";

  profile = ''
    export ANDROID_HOME=${android-sdk}/share/android-sdk
    export JAVA_HOME=${pinnedJDK}
    export NIX_SHELL="1"
  '';
}).env
```
```nix
{
  inputs = {
    android-nixpkgs.url = "github:tadfisher/android-nixpkgs";
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, android-nixpkgs, nixpkgs, ... } @ inputs:

  let
    android-pkgs = with pkgs; callPackage android-nixpkgs {};
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; config.allowUnfree = true; } ;
    android-sdk = android-pkgs.sdk (p: with p; [
      cmdline-tools-latest
      build-tools-33-0-0
      platform-tools
      platforms-android-33
    ]);
    pinnedJDK = pkgs.jdk23;
  in

  {
    shell = pkgs.mkShell {
      packages = [
        pkgs.flutter
        pkgs.dart
        
        pinnedJDK
        
        android-sdk

        pkgs.python313
      ];

      JAVA_HOME = pinnedJDK;

      ANDROID_HOME = "${android-sdk}/share/android-sdk";
      ANDROID_SDK_ROOT = "${android-sdk}/share/android-sdk";

      NIX_SHELL = "1";
    };
  };
}
```
I've not tested on Android. But i really recommend every time you add another deps on the shell you rather run both commands combined: `flutter clean` and `flutter run -v`.

Both above are running even on new projects, it was not needed to override `gradle` flags since it already came with `gradlew`.

It's my `2-day` experience, hope i can help someone.

## Updates

> EDIT 1: not able to run on Android with the above scripts.

> EDIT 2: i was not able to run External Android with buildFSHEnv since i need to passthrough USB port to the container

So, i persisted on running with `mkShell`

The last problem i had is running `aapt2`. Even with the standard override from wiki:
```nix
GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/28.0.3/aapt2";
```
It still returns errors related to multiple SDK versions being used.

The nixpkgs has a patched `aapt2` that is not tighten to the SDK version.

I modified the script to this:
```nix
{
  inputs = {
    android-nixpkgs.url = "github:tadfisher/android-nixpkgs";
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, android-nixpkgs, nixpkgs, ... } @ inputs:

  let
    android-pkgs = with pkgs; callPackage android-nixpkgs {};
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; config.allowUnfree = true; } ;
    android-sdk = android-pkgs.sdk (p: with p; [
      cmdline-tools-latest
      build-tools-33-0-1
      build-tools-35-0-0
      platform-tools
      platforms-android-33
      platforms-android-35
    ]);
    pinnedJDK = pkgs.jdk21;
  in

  {
    shell = pkgs.mkShell {
      packages = [
        pkgs.flutter
        pkgs.dart
        pkgs.aapt
        
        pinnedJDK
        
        android-sdk

        pkgs.python313
      ];

      JAVA_HOME = pinnedJDK;

      ANDROID_HOME = "${android-sdk}/share/android-sdk";
      ANDROID_SDK_ROOT = "${android-sdk}/share/android-sdk";

      NIX_SHELL = "1";

      GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${pkgs.aapt}/bin/aapt2";
    };
  };
}
```
![Image](https://github.com/user-attachments/assets/1544a096-3515-4c95-b87b-b28451f92f75)

It's a workaround, if anyone have a better solution, please tell me.

https://developer.android.com/tools/aapt2
