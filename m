From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Wed, 08 Nov 2023 15:25:58 +0000
Message-ID: <262188.c1802117351@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#issuecomment-1802117351
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying this branch to try out flutter and I get a NullPointerException after doing
```sh
flutter create test
cd test
flutter build apk
```

here's my flake.nix
```nix
{
  nixConfig = {
    extra-trusted-public-keys = "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw=";
    extra-substituters = "https://devenv.cachix.org";
  };

  inputs = {
    nixpkgs = {
      #url = "github:NixOS/nixpkgs/nixos-23.05";
      url = "github:Fructokinase/nixpkgs/flutter";
    };
    android-nixpkgs = {
      url = "github:tadfisher/android-nixpkgs/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    devenv = {
      url = "github:cachix/devenv";
      # don't override deps to be able to use the cache
    };
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {nixpkgs, flake-parts, ...}: flake-parts.lib.mkFlake { inherit inputs; } {
    imports = [
      inputs.devenv.flakeModule
    ];
    systems = nixpkgs.lib.systems.flakeExposed;

    perSystem = {system, pkgs, ...}: {
      # override pkgs to allow unfree and android_sdk
      _module.args.pkgs = import nixpkgs {
        inherit system;
        config = {
          android_sdk.accept_license = true;
          allowUnfree = true;
        };
      };

      devenv.shells.default = let
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          platformVersions = [ "32" ];
          abiVersions = [ "x86_64" ];
        };
        androidSdk = androidComposition.androidsdk;
        #androidSdk = inputs.android-nixpkgs.sdk.${system} (sdkPkgs: with sdkPkgs; [
        #  cmdline-tools-latest
        #  build-tools-30-0-3
        #  build-tools-33-0-2
        #  build-tools-34-0-0
        #  platform-tools
        #  emulator
        #  platforms-android-30
        #  platforms-android-31
        #  platforms-android-33
        #  platforms-android-34
        #]);

      in {
        packages = with pkgs; [
          android-studio
          flutter
          #google-chrome
          
          ## build deps

          androidSdk

          #cmake
          #ninja
          #pkg-config
        ];

        enterShell = ''
              export PATH="${androidSdk}/bin:$PATH"
        '';

         languages.java = {
           enable = true;
           gradle.enable = true;
           jdk.package = pkgs.jdk17;
         };

        env = rec {
          ANDROID_HOME = "${androidSdk}/libexec/android-sdk/";
          #ANDROID_HOME = "${androidSdk}/share/android-sdk";
          ANDROID_SDK_ROOT = ANDROID_HOME; # deprecated
          #CHROME_EXECUTABLE = "${pkgs.google-chrome}/bin/google-chrome-stable";
          # Fix an issue with Flutter using an older version of aapt2, which does not know
          # an used parameter.
          #GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${ANDROID_HOME}/build-tools/32.0.0/aapt2";
          #GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${pkgs.aapt}/bin/aapt2";
        };
      };
    };
  };
}

```

and the error:
```
FAILURE: Build failed with an exception.

* Where:
Build file '/nix/store/l2m17ghqv161cqvwhwhx7ji13blqf8k8-flutter-3.13.4-unwrapped/packages/flutter_tools/gradle/build.gradle.kts' line: 36

* What went wrong:
java.lang.NullPointerException (no error message)

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 12s
Running Gradle task 'assembleRelease'...                           13.4s
Gradle task assembleRelease failed with exit code 1


```
