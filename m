From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dm-tree: fix darwin build
Date: Mon, 29 Jul 2024 18:32:42 +0000
Message-ID: <329946.rc1695685776@nixpkgs.nixlore.dev>
In-Reply-To: <329946.rc1693492552@nixpkgs.nixlore.dev>
References: <329946@nixpkgs.nixlore.dev> <329946.rc1693492552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329946#discussion_r1695685776
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -5,13 +5,25 @@
> [...]
>    wrapt,
>  }:
> -
> +let
> +  patchCMakeAbseil = fetchpatch {
> +    name = "0001-don-t-rebuild-abseil.patch";
> +    url = "https://raw.githubusercontent.com/conda-forge/dm-tree-feedstock/93a91aa2c13240cecf88133e2885ade9121b464a/recipe/patches/0001-don-t-rebuild-abseil.patch";
> +    sha256 = "08fqygfwpi2645079mv0s6d1q6psy50rg7q1l90r42f1l40z4acq";

Done
