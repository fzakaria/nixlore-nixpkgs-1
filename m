From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: move to openexr_3
Date: Wed, 22 Jan 2025 15:41:04 +0000
Message-ID: <375163.rc1925543830@nixpkgs.nixlore.dev>
In-Reply-To: <375163.rc1925522861@nixpkgs.nixlore.dev>
References: <375163@nixpkgs.nixlore.dev> <375163.rc1925522861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375163#discussion_r1925543830
X-GitHub-Login: LeSuisse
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

Hum OK but it won't make the diff smaller (overrides will need to be removed) and it will generate extra work because we will have to add back the definition in `all-packages.nix` of some of the packages under `by-name`. Not sure that's the right call for this situation.
