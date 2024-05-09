From: "dvtkrlbs" <dvtkrlbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter package in dev shell fails to build for ios
Date: Thu, 09 May 2024 09:26:00 +0000
Message-ID: <310296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310296
X-GitHub-Login: dvtkrlbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run `flutter run` with an ios emulator or `flutter build ios` it fails with the log message
```
Building com.example.fluttravel for device (ios-release)...
Automatically signing iOS for device deployment using specified development team in Xcode project: 62YP768JPR
Running Xcode build...
Xcode build done.                                            9.0s
Failed to build iOS app
Error (Xcode): Target release_unpack_ios failed: Error: Flutter failed to create a directory at
"/nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/artifacts".


Encountered error while building for device.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. create a flake with a flutter package in the dev shell
2. run an ios build 	`flutter run` or `flutter build ios`
3. fails to create some directory in the nix store

### Expected behavior
the ios project should build

### Screenshots
here is my flake.nix
```
{
  description = "Fluttravel";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    android.url = "github:tadfisher/android-nixpkgs";
    # flutter-nix.url = "github:maximoffua/flutter.nix";
  };
  outputs = {
    self,
    nixpkgs,
    flake-utils,
    android,
    #flutter-nix,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          #flutter-nix.overlays.default
        ];
      };
      #flutter-sdk = flutter-nix.packages.${system};
      android-sdk = android.sdk.${system} (
        sdkPkgs:
          with sdkPkgs;
            [
              build-tools-30-0-3
              build-tools-34-0-0
              cmdline-tools-latest
              emulator
              platform-tools
              platforms-android-33
              platforms-android-34
              sources-android-34
            ]
            ++ pkgs.lib.optionals pkgs.stdenv.isAarch64 [
              system-images-android-34-google-apis-playstore-arm64-v8a
            ]
            ++ pkgs.lib.optionals (!pkgs.stdenv.isAarch64) [
              system-images-android-34-google-apis-playstore-x86-64
            ]
      );
    in {
      devShell = with pkgs;
        mkShellNoCC {
          buildInputs = [
            flutter
            jdk
            android-sdk
            jdk19
            #flutter-nix.packages.${system}.flutter
          ];

          JAVA_HOME = jdk19.home;
          CHROME_EXECUTABLE = "google-chrome-stable";

          # Fix an issue with Flutter using an older version of aapt2, which does not know
          # an used parameter.
          GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${android-sdk}/share/android-sdk/build-tools/34.0.0/aapt2";
          FLUTTER_GRADLE_PLUGIN_BUILDDIR = "~/.cache/flutter/gradle-plugin";
        };
    });
}

```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@babariviere @ericdallo @FlafyDev @hacker1024

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```
this is a pure flake setup so probably that is the reason nixpkgs outputs not found

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310296
