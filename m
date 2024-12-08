From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Sun, 08 Dec 2024 09:35:01 +0000
Message-ID: <363130.rc1874720094@nixpkgs.nixlore.dev>
In-Reply-To: <363130.patch.214660c708de@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.patch.214660c708de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1874720094
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -68,96 +68,102 @@ let
> [...]
> -    "cuda12.2-3.10" = fetchurl {
> -      url = "https://storage.googleapis.com/jax-releases/cuda12/jaxlib-${version}+cuda12.cudnn89-cp310-cp310-manylinux2014_x86_64.whl";
> -      hash = "sha256-PXtWv+UEcMWF8LhWe6Z1UGkf14PG3dkJ0Iop0LiimnQ=";
> -    };
> -    "cuda12.2-3.11" = fetchurl {
> -      url = "https://storage.googleapis.com/jax-releases/cuda12/jaxlib-${version}+cuda12.cudnn89-cp311-cp311-manylinux2014_x86_64.whl";
> -      hash = "sha256-QO2WSOzmJ48VaCha596mELiOfPsAGLpGctmdzcCHE/o=";
> +    "x86_64-linux" = fetchurl {

TODO:
Since CUDA support is now available as a plug-in system, it needs to be added to the dependencies as a separate package.
