From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: Test LERC support
Date: Wed, 21 Feb 2024 04:46:23 +0000
Message-ID: <290292.rc1496897460@nixpkgs.nixlore.dev>
In-Reply-To: <290292.rc1496862828@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev> <290292.rc1496862828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292#discussion_r1496897460
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -103,6 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DGDAL_USE_INTERNAL_LIBS=OFF"
>      "-DGEOTIFF_INCLUDE_DIR=${lib.getDev libgeotiff}/include"
>      "-DGEOTIFF_LIBRARY_RELEASE=${lib.getLib libgeotiff}/lib/libgeotiff${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    "-DLERC_INCLUDE_DIR=${lib.getDev lerc}/include" # TODO: GEOTIFF, GIF, JPEG, JSONC, LERC, OPENCAD, PNG, QHULL, TIFF, ZLIB

This was for my benefit, but basically once LERC support has been solved I want to also make sure all those internal libraries (disabled by `-DGDAL_USE_INTERNAL_LIBS=OFF`) work.
