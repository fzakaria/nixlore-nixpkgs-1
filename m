From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: move to openexr_3
Date: Wed, 22 Jan 2025 15:28:40 +0000
Message-ID: <375163.rc1925522861@nixpkgs.nixlore.dev>
In-Reply-To: <375163@nixpkgs.nixlore.dev>
References: <375163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375163#discussion_r1925522861
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -13,7 +13,7 @@
>  , libjpegSupport ? true, libjpeg
>  , djvulibreSupport ? true, djvulibre
>  , lcms2Support ? true, lcms2
> -, openexrSupport ? !stdenv.hostPlatform.isMinGW, openexr
> +, openexrSupport ? !stdenv.hostPlatform.isMinGW, openexr_3

FYI, https://github.com/NixOS/nixpkgs/pull/375773#discussion_r1925252383 : we shouldn't change the override interface and instead change the version in `all-packages.nix` with `override`. It will only make #367406 diff smaller in the end!
