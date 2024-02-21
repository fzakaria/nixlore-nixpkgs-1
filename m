From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: Test LERC support
Date: Wed, 21 Feb 2024 15:20:03 +0000
Message-ID: <290292.rc1497776941@nixpkgs.nixlore.dev>
In-Reply-To: <290292.rc1496862828@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev> <290292.rc1496862828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292#discussion_r1497776941
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -103,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DGDAL_USE_INTERNAL_LIBS=OFF"
>      "-DGEOTIFF_INCLUDE_DIR=${lib.getDev libgeotiff}/include"
>      "-DGEOTIFF_LIBRARY_RELEASE=${lib.getLib libgeotiff}/lib/libgeotiff${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    "-DLERC_INCLUDE_DIR=${lib.getDev lerc}/include" # TODO: GEOTIFF, GIF, JPEG, JSONC, LERC, OPENCAD, PNG, QHULL, TIFF, ZLIB

According [gdal docs](https://gdal.org/development/building_from_source.html#cmdoption-arg-LERC_INCLUDE_DIR) `LERC_INCLUDE_DIR` should be set to the single one directory containing `Lerc_c_api.h` file. I don't understand the comment about adding more formats there as well.
