From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add LERC support
Date: Mon, 26 Feb 2024 16:37:20 +0000
Message-ID: <290556.rc1502961611@nixpkgs.nixlore.dev>
In-Reply-To: <290556.rc1502432036@nixpkgs.nixlore.dev>
References: <290556@nixpkgs.nixlore.dev> <290556.rc1502432036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290556#discussion_r1502961611
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
>  
>    # TODO: opengl support (bogus configure detection)
>    propagatedBuildInputs = [
> +    lerc

It wasn't clear to us as well.

From [GDAL documentation](https://gdal.org/drivers/raster/gtiff.html#creation-options)

"""
LERC and LERC_DEFLATE are available only when using internal libtiff for GDAL < 3.3.0. Since GDAL 3.3.0, LERC compression is also available **when building GDAL against external libtiff** >= 4.3.0, **built itself against https://github.com/esri/lerc**
"""
