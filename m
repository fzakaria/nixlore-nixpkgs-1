From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Wed, 18 Sep 2024 10:23:56 +0000
Message-ID: <341147.c2358093318@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2358093318
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@medanisjbara Thanks alot.
i have ignored first run error. on second try im getting GL error.
```console
Launching lib/main.dart on Linux in debug mode...
Building Linux application...                                           
✓ Built build/linux/x64/debug/bundle/my_app
(my_app:30109): Gtk-WARNING **: 15:50:35.262: Theme directory apps@2x/22 of theme WhiteSur has no size field
(my_app:30109): Gtk-WARNING **: 15:50:35.262: Theme directory apps@2x/32 of theme WhiteSur has no size field
(my_app:30109): Gtk-WARNING **: 15:50:35.262: Theme directory preferences@2x/22 of theme WhiteSur has no size field
(my_app:30109): Gdk-CRITICAL **: 15:50:35.292: gdk_gl_context_make_current: assertion 'GDK_IS_GL_CONTEXT (context)' failed
** (my_app:30109): WARNING **: 15:50:35.292: Failed to initialize GLArea: No GL implementation is available
```
New Config for `nix develop`:
```nix
{
  description = "Flutter 3.13.x";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/24.05";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        config = {
          android_sdk.accept_license = true;
          allowUnfree = true;
        };
      };
      buildToolsVersion = "34.0.0";
      androidComposition = pkgs.androidenv.composeAndroidPackages {
        buildToolsVersions = [buildToolsVersion "28.0.3"];
        platformVersions = ["34" "28"];
        abiVersions = ["armeabi-v7a" "arm64-v8a"];
      };
      androidSdk = androidComposition.androidsdk;
    in {
      devShell = with pkgs;
        mkShell rec {
          ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
          buildInputs = [
            flutter
            androidSdk # The customized SDK that we've made above
            jdk17
            pkg-config
            gtk3
          ];
        };
    });
}
```
#334430 Duplicate?!

Edit: Aim is to build linux app
