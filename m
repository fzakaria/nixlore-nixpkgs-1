From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 16:50:47 +0000
Message-ID: <370661.rc1901975903@nixpkgs.nixlore.dev>
In-Reply-To: <370661.rc1901970793@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev> <370661.rc1901970793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#discussion_r1901975903
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9212,7 +9202,7 @@ with pkgs;
>    goocanvas3 = callPackage ../development/libraries/goocanvas/3.x.nix { };
>    grpc = darwin.apple_sdk_11_0.callPackage ../development/libraries/grpc {
>      stdenv = if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
> -      then overrideSDK darwin.apple_sdk_11_0.stdenv { darwinMinVersion = "10.13"; }
> +      then overrideSDK stdenv { darwinMinVersion = "10.13"; }
>        else stdenv;

I guess dropping `overrideSDK` here will result in 500+ rebuilds...
