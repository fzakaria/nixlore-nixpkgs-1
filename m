From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Thu, 22 May 2025 06:32:05 +0000
Message-ID: <395096.c2900072714@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2900072714
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is not needed anymore since this is merged [#406579](https://github.com/NixOS/nixpkgs/pull/406579)

i'm using this flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    android-nixpkgs.url = "github:tadfisher/android-nixpkgs";
  };

  outputs = {
    self,
    nixpkgs,
    flake-parts,
    ...
  } @ inputs:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
      perSystem = {
        pkgs,
        system,
        lib,
        ...
      }: {
        devShells.default = let
          pkgs = import nixpkgs {
            inherit system;
            config = {
              allowUnfree = true;
              android_sdk.accept_license = true;
            };
            overlays = [];
          };

          android-nixpkgs = pkgs.callPackage inputs.android-nixpkgs {};
          androidSdk = android-nixpkgs.sdk (sdkPkgs:
            with sdkPkgs; [
              cmdline-tools-latest
              build-tools-34-0-0
              build-tools-30-0-3
              platform-tools
              platforms-android-34
              platforms-android-33
              platforms-android-31
              platforms-android-30
              emulator
            ]);
          PWD = builtins.getEnv "PWD";
        in
          pkgs.mkShell {
            CHROME_EXECUTABLE = lib.getExe pkgs.ungoogled-chromium;
            ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
            ANDROID_NDK_ROOT = "${androidSdk}/libexec/android-sdk/ndk-bundle";
            ANDROID_AVD_HOME = "${PWD}/.android/avd";
            ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
            FLUTTER_SDK = "${pkgs.flutter}";
            GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/share/android-sdk/build-tools/34.0.0/aapt2";
            buildInputs = with pkgs; [
              ungoogled-chromium
              flutter
              melos
              jdk17
              androidSdk
              clang
              dart
              cmake
              ninja
              android-tools
              pkg-config
              gtk3
              gtk3.dev
              glib
              glib.dev
              pango
              cairo
              atk
              xorg.libX11
              xorg.libXtst
              xorg.libXi
              mesa-demos
            ];
          };
        formatter = pkgs.alejandra;
      };
    };
}
```

but I continue having the same issue:

```bash
Running Gradle task 'assembleDebug'...                              5.1s
Error: Gradle task assembleDebug failed with exit code 1
```

```bash
● flutter doctor -v
[✓] Flutter (Channel stable, 3.29.3, on NixOS 25.11 (Xantusia) 6.14.7-cachyos, locale
    en_US.UTF-8) [93ms]
    • Flutter version 3.29.3 on channel stable at
      /nix/store/xs4n6wnipwwarznpiimcrfax4jqqzyjr-flutter-wrapped-3.29.3-sdk-links
    • Upstream repository https://github.com/flutter/flutter.git
    • Framework revision nixpkgs000 (), 1970-01-01 00:00:00
    • Engine revision cf56914b32
    • Dart version 3.7.2
    • DevTools version 2.42.3

[✓] Android toolchain - develop for Android devices (Android SDK version 34.0.0) [1,593ms]
    • Android SDK at
      /nix/store/y2cn4cp1fy9s7l0wnz81d0y5ckgnyp1x-android-sdk-env/share/android-sdk
    • Platform android-34, build-tools 34.0.0
    • ANDROID_HOME =
      /nix/store/y2cn4cp1fy9s7l0wnz81d0y5ckgnyp1x-android-sdk-env/share/android-sdk
    • ANDROID_SDK_ROOT =
      /nix/store/y2cn4cp1fy9s7l0wnz81d0y5ckgnyp1x-android-sdk-env/share/android-sdk
    • Java binary at:
      /nix/store/063dnz6gcvjwa0caiv637adqci11gap8-openjdk-17.0.14+7/lib/openjdk/bin/java
      This JDK is specified by the JAVA_HOME environment variable.
      To manually set the JDK path, use: `flutter config --jdk-dir="path/to/jdk"`.
    • Java version OpenJDK Runtime Environment (build 17.0.14+7-nixos)
    • All Android licenses accepted.

[✓] Chrome - develop for the web [18ms]
    • CHROME_EXECUTABLE =
      /nix/store/jkpa67i4qjvg5qdf2y28fwd280lba233-ungoogled-chromium-136.0.7103.113/bin/chromium

[✓] Linux toolchain - develop for Linux desktop [150ms]
    • clang version 19.1.7
    • cmake version 3.31.6
    • ninja version 1.12.1
    • pkg-config version 0.29.2

[!] Android Studio (not installed) [14ms]
    • Android Studio not found; download from https://developer.android.com/studio/index.html
      (or visit https://flutter.dev/to/linux-android-setup for detailed instructions).

[✓] Connected device (3 available) [242ms]
    • XT2171 3 (mobile) • ZY32FFVFPB • android-arm64  • Android 12 (API 31)
    • Linux (desktop)   • linux      • linux-x64      • NixOS 25.11 (Xantusia) 6.14.7-cachyos
    • Chrome (web)      • chrome     • web-javascript • Chromium 136.0.7103.113

[✓] Network resources [1,225ms]
    • All expected network resources are available.

! Doctor found issues in 1 category.
```
