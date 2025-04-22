From: "gs-101" <gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Tue, 22 Apr 2025 20:19:44 +0000
Message-ID: <341147.c2822385542@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2822385542
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went some steps further to get the Android licenses accepted, but not sure how to get the emulator running:
```nix
# See the following issues and repositories:
# <https://github.com/NixOS/nixpkgs/issues/23910>
# <https://github.com/stuzenz/flutter-with-devenv.sh>
# <https://github.com/NixOS/nixpkgs/pull/89775>

{
  description = "Flutter dev environment";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };
        buildToolVersion = "34.0.0";
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          buildToolsVersions = [
            buildToolVersion
            "33.0.1"
            "30.0.3"
          ];
          platformVersions = [
            "34"
            "33"
            "32"
            "31"
          ];
          abiVersions = [ "x86_64" ];
          extraLicenses = [
            # Already accepted for you with accept_license = true.
            # "android-sdk-license"

            # These aren't, but are useful for more uncommon setups.
            "android-sdk-preview-license"
            "android-googletv-license"
            "android-sdk-arm-dbt-license"
            "google-gdk-license"
            "intel-android-extra-license"
            "intel-android-sysimage-license"
            "mips-android-sysimage-license"
          ];
        };
        androidSdk = androidComposition.androidsdk;
        flutter_pkg = pkgs.flutter;
      in
        {
          devShell =
            with pkgs;
          mkShell rec {
            ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
            GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/${buildToolVersion}/aapt2";
            ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
            JAVA_HOME = "${pkgs.jdk17}";
            buildInputs = [
              flutter_pkg
              androidSdk
              jdk17
              # extra deps https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2359171650
              libsysprof-capture
              pkg-config
              gtk3
              pcre2.dev
              util-linux.dev
              libselinux
              libsepol
              libthai
              libdatrie
              xorg.libXdmcp
              xorg.libXtst
              lerc.dev
              libxkbcommon
              libepoxy
              chromium
            ];

            shellHook = ''
              export PATH=$PATH:${androidSdk}/libexec/android-sdk/platform-tools
              export PATH=$PATH:${androidSdk}/libexec/android-sdk/cmdline-tools/latest/bin
              export PATH=$PATH:${androidSdk}/libexec/android-sdk/emulator
              export PATH="$PATH:$HOME/.pub-cache/bin"
              export CHROME_EXECUTABLE=$(which chromium)

              echo "Flutter SDK: ${flutter_pkg.version}"
              echo "Android SDK: ${androidSdk.version}"
              if [ -n "$BASH" ]; then
                ${pkgs.flutter}/bin/flutter bash-completion > .flutter-completions
                source .flutter-completions
              fi
            '';
          };
        }
    );
}
```
I also added a browser for WebDev, but `buildInputs` seems to be the wrong place for it.

I did this because I still can't get the Linux app to build properly, I get:
```
[ +105 ms] executing: /nix/store/hp9mkijqwmzd27155sv7a4bf4cm4lccm-androidsdk/libexec/android-sdk/platform-tools/adb devices -l
[  +26 ms] List of devices attached
[   +6 ms] Connected devices:
[  +43 ms] Linux (desktop) • linux  • linux-x64      • Guix System 6.13.11
[        ] Chrome (web)    • chrome • web-javascript • Chromium 135.0.7049.95
[        ] [1]: Linux (linux)
[        ] [2]: Chrome (chrome)
[        ] Please choose one (or "q" to quit)
[        ] :

[Irrelevant context removed]

[ +228 ms] Fontconfig error: Cannot load default config file: No such file: (null)
[   +4 ms] (com.example.app:21935): Gdk-CRITICAL **: 17:16:11.278: gdk_gl_context_make_current: assertion 'GDK_IS_GL_CONTEXT (context)' failed
[        ] ** (com.example.app:21935): WARNING **: 17:16:11.278: Failed to initialize GLArea: No GL implementation is available
[        ] ** (com.example.app:21935): CRITICAL **: 17:16:11.279: FlutterEngineDisplayId fl_display_monitor_get_display_id(FlDisplayMonitor *, GdkMonitor *): assertion 'FL_IS_DISPLAY_MONITOR(self)' failed
[  +18 ms] ** (com.example.app:21935): CRITICAL **: 17:16:11.297: FlutterEngineDisplayId fl_display_monitor_get_display_id(FlDisplayMonitor *, GdkMonitor *): assertion 'FL_IS_DISPLAY_MONITOR(self)' failed
[  +20 ms] ** (com.example.app:21935): CRITICAL **: 17:16:11.317: FlutterEngineDisplayId
fl_display_monitor_get_display_id(FlDisplayMonitor *, GdkMonitor *): assertion
'FL_IS_DISPLAY_MONITOR(self)' failed
[        ] ** (com.example.app:21935): CRITICAL **: 17:16:11.317: FlutterEngineDisplayId
fl_display_monitor_get_display_id(FlDisplayMonitor *, GdkMonitor *): assertion
'FL_IS_DISPLAY_MONITOR(self)' failed
[ +341 ms] ** (com.example.app:21935): CRITICAL **: 17:16:11.659: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[ +359 ms] ** (com.example.app:21935): CRITICAL **: 17:16:12.018: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[  +39 ms] ** (com.example.app:21935): CRITICAL **: 17:16:12.058: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[  +16 ms] ** (com.example.app:21935): CRITICAL **: 17:16:12.075: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[+1047 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.122: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[   +7 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.130: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[   +7 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.138: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[   +8 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.146: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[   +7 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.154: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[   +8 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.162: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[   +7 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.170: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[   +8 ms] ** (com.example.app:21935): CRITICAL **: 17:16:13.178: void
fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion
'FL_IS_KEYBOARD_MANAGER(self)' failed
[+9058 ms] ** (com.example.app:21935): CRITICAL **: 17:16:22.236: FlutterEngineDisplayId
fl_display_monitor_get_display_id(FlDisplayMonitor *, GdkMonitor *): assertion
'FL_IS_DISPLAY_MONITOR(self)' failed
```
EDIT: I tried to follow the [instructions in the devenv repo](https://github.com/stuzenz/flutter-with-devenv.sh?tab=readme-ov-file#when-in-the-instantiated-devenv-shell), but got an error:
```
$ avdmanager create avd -n android-simple -k "system-images;android-32;google_apis_playstore;x86_64"
[=======================================] 100% Fetch remote repository...
Error: Package path is not valid. Valid system image paths are:
null
```
