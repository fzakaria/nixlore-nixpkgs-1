From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Thu, 17 Apr 2025 12:17:12 +0000
Message-ID: <289936.c2812680655@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2812680655
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put together a flake that is only ~8 months behind the latest versions, you can create a flutter project with it and run it on android:
```nix
{
  description = "Flutter 3.22.2";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/4877ea239f4d02410c3516101faf35a81af0c30e"; # 2024-08-13
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      nixpkgs,
      flake-utils,
      ...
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
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          buildToolsVersions = [
            "28.0.3"
            "30.0.3"
            "33.0.0"
            "34.0.0"
          ];
          platformVersions = [
            "28"
            "33"
            "34"
          ];
          abiVersions = [
            "armeabi-v7a"
            "arm64-v8a"
          ];
        };
        androidSdk = androidComposition.androidsdk;
      in
      {
        devShell =
          with pkgs;
          mkShell {
            ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
            GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${androidSdk}/libexec/android-sdk/build-tools/34.0.0/aapt2";
            buildInputs = [
              flutter
              androidSdk # The customized SDK that we've made above
              jdk17
            ];
          };
      }
    );
}
```
To use it:
1. save the above to `flake.nix` file and stage it with `git`
2.  `nix develop`
3. `flutter create your-project`
4. `cd your-project && flutter run`

Posting it here as I couldn't find an "official" way to develop flutter apps on nix that works and not years behind the latest flutter. Probably the older build tools versions can be dropped, but I kept them just in case, I don't know much about flutter yet.

Sources used:
- https://nixos.wiki/wiki/Flutter
- https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2327450714
- https://discourse.nixos.org/t/problem-building-flutter-app-for-android/35593
