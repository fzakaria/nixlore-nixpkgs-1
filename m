From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Thu, 13 Mar 2025 00:23:48 +0000
Message-ID: <375212.rc1992471417@nixpkgs.nixlore.dev>
In-Reply-To: <375212.rc1991850712@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev> <375212.rc1991850712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#discussion_r1992471417
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -19,7 +19,7 @@ let
>    providedCpuTypes = builtins.filter (arch: builtins.elem arch validCpuTypes) (
>      builtins.attrNames sourcePerArch
>    );
> -  result = stdenv.mkDerivation {
> +  result = stdenv.mkDerivation rec {

I always forget that I'm supposed to use `finalAttrs` instead. Updated
