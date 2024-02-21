From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Split tests into separate attributes
Date: Wed, 21 Feb 2024 05:10:47 +0000
Message-ID: <290298.rc1496920277@nixpkgs.nixlore.dev>
In-Reply-To: <290298.rc1496861049@nixpkgs.nixlore.dev>
References: <290298@nixpkgs.nixlore.dev> <290298.rc1496861049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290298#discussion_r1496920277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -270,8 +271,60 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  passthru.tests = {
> -    gdal = callPackage ./tests.nix { gdal = finalAttrs.finalPackage; };
> +  passthru.tests = let
> +    gdal = finalAttrs.finalPackage;
> +  in {
> +    ogrinfo-gdal-version = runCommand "${gdal.pname}-ogrinfo-gdal-version" { } ''
> +      ${gdal}/bin/ogrinfo --version | grep 'GDAL ${gdal.version}'

No it's already used quite a bit in nixpkgs.
