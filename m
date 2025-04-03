From: "dvishal485" <dvishal485@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Thu, 03 Apr 2025 07:04:35 +0000
Message-ID: <341147.c2774683468@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2774683468
X-GitHub-Login: dvishal485
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2359171650, the given deps helped to make all nagging stop except one - `Package 'sysprof-capture-4', required by 'glib-2.0', not found`.
Although the package still builds and runs just fine without this, but I got this error message removed by adding `libsysprof-capture`.

At this point, I don't even know why everything is in the way it is. What is the point of living in this world where the mortals are trying to build something for themselves and other mortals? Flutter configuration using nix as a nix-newbie is exhausting.

Here is the final _glued-together_ `flake.nix` which I run using `nix develop`.

```nix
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
            ];

            shellHook = ''
              export PATH=$PATH:${androidSdk}/libexec/android-sdk/platform-tools
              export PATH=$PATH:${androidSdk}/libexec/android-sdk/cmdline-tools/latest/bin
              export PATH=$PATH:${androidSdk}/libexec/android-sdk/emulator
              export PATH="$PATH:$HOME/.pub-cache/bin"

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

If someone got a better flake, please share its reference.
