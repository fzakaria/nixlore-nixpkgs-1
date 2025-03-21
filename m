From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: androidsdk arm64-v8a-29_r13 due to incorrect hash
Date: Fri, 21 Mar 2025 03:12:37 +0000
Message-ID: <391715.c2742140368@nixpkgs.nixlore.dev>
In-Reply-To: <391715@nixpkgs.nixlore.dev>
References: <391715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391715#issuecomment-2742140368
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also happens with the flake code from the wiki:

flake.nix
```
{
description = "Flutter 3.13.x";
inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/23.11";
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
      androidSdk = pkgs.androidenv.androidPkgs_9_0.androidsdk;
    in
    {
      devShell =
        with pkgs; mkShell rec {
          ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
          buildInputs = [
            flutter
            androidsdk
            jdk17
          ];
        };
    });
}
```

```
[davidak@gaming:~/info/personal-science-experimente]$ nix develop
warning: Git tree '/home/davidak/info/personal-science-experimente' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/kads0pz16w5wp5vvkjgzwyivdrncpmcs-arm64-v8a-29_r13.zip.drv':
         specified: sha1-XvSIjOR6JKnpbkVBj5/SbxyODxM=
            got:    sha1-+Wse5nfxvS3c/wuTSF6cZdsuYWA=
error: 1 dependencies of derivation '/nix/store/65b0j9zd1qalal9w5k2lw2r0x3z2x73c-android-sdk-system-image-29-google_apis-arm64-v8a-system-image-29-google_apis-x86-system-image-29-google_apis-x86_64-29-google_apis-arm64-v8a-29-google_apis-x86-29-google_apis-x86_64.drv' failed to build
error: 1 dependencies of derivation '/nix/store/skzb2vahlspw2s6v88y61mhdvvx8a3sj-androidsdk.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xv4plffp7by10xlmbnahdh3i4561vjh5-nix-shell-env.drv' failed to build
```
