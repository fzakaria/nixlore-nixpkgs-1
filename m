From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfio: init at 20221025
Date: Mon, 22 Jan 2024 00:46:52 +0000
Message-ID: <278343.rc1461244785@nixpkgs.nixlore.dev>
In-Reply-To: <278343@nixpkgs.nixlore.dev>
References: <278343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278343#discussion_r1461244785
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfio/default.nix b/pkgs/development/libraries/libbfio/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "20221025";
> +  pname = "libbfio";
> +
> +  src = fetchurl {
> +    url = "https://github.com/libyal/libbfio/releases/download/${version}/libbfio-alpha-${version}.tar.gz";
> +    hash = "sha256-GBS9oVZxdvo4Sv8DaZU0t97aN1oHktkvAsPpemLlOyc=";
> +  };

nit: consider using `finalAttrs` and `fetchzip`

hash might need to be recalculated.

I also flipped the order of `pname` and `version`, but I don't consider it important.

```suggestion
, fetchzip
, fetchpatch
, stdenv
, gettext
, libtool
, pkg-config
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "libbfio";
  version = "20221025";

  src = fetchzip {
    url = "https://github.com/libyal/libbfio/releases/download/${finalAttrs.version}/libbfio-alpha-${finalAttrs.version}.tar.gz";
    hash = "sha256-GBS9oVZxdvo4Sv8DaZU0t97aN1oHktkvAsPpemLlOyc=";
  };
```
