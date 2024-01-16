From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsix: Fix Font Issues
Date: Tue, 16 Jan 2024 23:21:09 +0000
Message-ID: <281392.rc1454193186@nixpkgs.nixlore.dev>
In-Reply-To: <281392.patch.7de26cd22225@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev> <281392.patch.7de26cd22225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392#discussion_r1454193186
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, imagemagick }:
> +{ lib, stdenv, fetchFromGitHub, makeBinaryWrapper, imagemagick }:
>  
> -stdenvNoCC.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

`stdenvNoCC` should be used for packages that don't require a C compiler. Using stdenv pulls in gcc/clang and other stuff needed for compiling C programs.
