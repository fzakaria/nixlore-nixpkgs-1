From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: Test LERC support
Date: Wed, 21 Feb 2024 15:21:36 +0000
Message-ID: <290292.rc1497779320@nixpkgs.nixlore.dev>
In-Reply-To: <290292.rc1496862539@nixpkgs.nixlore.dev>
References: <290292@nixpkgs.nixlore.dev> <290292.rc1496862539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290292#discussion_r1497779320
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -166,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
>        giflib
>        libjpeg
>        json_c
> -      lerc
> +      lerc # TODO: Remove?

GDAL should be built with lerc when it is found during configure phase. I believe dropping it would cause GDAL build without lerc support (see: https://gdal.org/development/building_from_source.html#cmdoption-arg-GDAL_USE_LERC).
