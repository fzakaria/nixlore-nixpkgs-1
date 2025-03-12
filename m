From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Wed, 12 Mar 2025 16:17:00 +0000
Message-ID: <375212.rc1991850712@nixpkgs.nixlore.dev>
In-Reply-To: <375212.patch.fb14d786b378@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev> <375212.patch.fb14d786b378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#discussion_r1991850712
X-GitHub-Login: Infinidoge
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

Be careful with `rec` here. If a user overrides a version on this derivation it won't properly update throughout the derivation, as far as I am aware.
