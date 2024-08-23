From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] petsc: removed default unfree dependencies
Date: Fri, 23 Aug 2024 16:53:05 +0000
Message-ID: <336781.rc1729256235@nixpkgs.nixlore.dev>
In-Reply-To: <336781.rc1729234564@nixpkgs.nixlore.dev>
References: <336781@nixpkgs.nixlore.dev> <336781.rc1729234564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336781#discussion_r1729256235
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/getdp/default.nix b/pkgs/applications/science/math/getdp/default.nix
> @@ -1,14 +1,15 @@
>  { lib, stdenv, fetchurl, cmake, gfortran, blas, lapack, mpi, petsc, python3 }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  mpiSupport = petsc.passthru.mpiSupport;
> +in stdenv.mkDerivation rec {

`mpiSupport` was moved to `passthru` in `petsc`, so fixed the path. To not pollute the derivation attrset also made it a variable not an attribute.
