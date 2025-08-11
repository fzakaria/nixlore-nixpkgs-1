From: "kolchurinvv" <kolchurinvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDartApplication's runtimeDependencies are not available in nix-shell
Date: Mon, 11 Aug 2025 14:57:34 +0000
Message-ID: <287980.c3175243449@nixpkgs.nixlore.dev>
In-Reply-To: <287980@nixpkgs.nixlore.dev>
References: <287980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287980#issuecomment-3175243449
X-GitHub-Login: kolchurinvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've struggled to run a flutter app on nix for a while. what ended up working for me is 
1. using flakes -- this, due to me only being able to find any reasonable material on flutter + nix in a flake format
2. building on top of what i could find so your own mileage may vary

here's the contents of my flake.nix:
```
{
  description = "Flutter environment";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
          config.permittedInsecurePackages = [
            "olm-3.2.16"
          ];
        };
        androidEnv = pkgs.androidenv.override { licenseAccepted = true; };
        androidComposition = androidEnv.composeAndroidPackages {
          ## Details about default values: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/compose-android-packages.nix
          #
          buildToolsVersions = [ "35.0.0" ];
          platformVersions = [ "34" "36" ];
          cmakeVersions = [ "3.22.1" ];
          includeNDK = true;
          ndkVersion = "27.0.12077973";
          useGoogleAPIs = true;
          includeSystemImages = true; # emulator related: system images are needed for the emulator.
          systemImageTypes = [ "google_apis" "google_apis_playstore" ];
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
      in
      {
        devShell = with pkgs; mkShell rec {
          ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
          ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
          JAVA_HOME = jdk21.home;
          JAVA_8_HOME = jdk8.home;
          JAVA_17_HOME = jdk17.home;
          FLUTTER_ROOT = flutter;
          DART_ROOT = "${flutter}/bin/cache/dart-sdk";
          CHROME_EXECUTABLE = "${google-chrome}/bin/google-chrome-stable";
          GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/35.0.0/aapt2";
          QT_QPA_PLATFORM = "wayland;xcb"; # emulator related: try using wayland, otherwise fall back to X
          # NB: due to the emulator's bundled qt version, it currently does not start with QT_QPA_PLATFORM="wayland".
          # Maybe one day this will be supported.
          buildInputs = [
            ## General needs
            flutter

            #bash fallback
            bashInteractive

            mesa-demos
            gradle
            protobuf
            buf
            pandoc
            libsecret.dev
            gtk3.dev
            grpcurl
            google-chrome
            chromedriver
            pkg-config

            ## Android target
            androidSdk
            jdk17
            jdk21
            jdk8  # for gradle sake...
          ];
          # emulator related: vulkan-loader and libGL shared libs are necessary for hardware decoding
          LD_LIBRARY_PATH = "${pkgs.lib.makeLibraryPath [vulkan-loader libGL]}";
          CMAKE_PREFIX_PATH = "${pkgs.lib.makeLibraryPath [libsecret.dev gtk3.dev]}";
          # Globally installed packages, which are installed through `dart pub global activate package_name`,
          # are located in the `$PUB_CACHE/bin` directory.
          shellHook = ''
            if [ -z "$PUB_CACHE" ]; then
              export PATH="$PATH:$HOME/.pub-cache/bin"
            else
              export PATH="$PATH:$PUB_CACHE/bin"
            fi

            flutter doctor -v

          '';
        };
      }
    );
}

```
side note for emulators. you can create them with either adm (android device management i think) cli. however i would recommend adding android studio to the packages and create a few that you need through the gui. i noticed that my keyboards wasn't being registered when i created emulators via cli most likely due to me not correctly adding the user inside the new shell to the adb group or something like that. the rabbit hole was too deep at this point and i need to actually ship some code at that point 😅. 
once you have the flakes enabled, put this into the root of the flutter project and run `nix develop` instead of `nix-shell`
