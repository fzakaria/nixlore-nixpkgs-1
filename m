From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Thu, 11 Apr 2024 21:35:39 +0000
Message-ID: <291705.rc1561778811@nixpkgs.nixlore.dev>
In-Reply-To: <291705.rc1560047719@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev> <291705.rc1560047719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#discussion_r1561778811
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -20,17 +20,17 @@
>  , stdenv
>    # Options:
>  , cudaSupport ? config.cudaSupport
> -, cudaPackagesGoogle
> +, cudaPackages

> I think before jax we also used to have a bunch of inherit statements for different variants of tf. If these are still around, we can keep them at cudaPackagesGoogle.

AFAICT ([code search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20cudapackagesgoogle&type=code)), `cudaPackagesGoogle` is only used in jaxlib and TF. In that case, I propose removing the `cudaPackagesGoogle` alias and having TF point to its own desired version of `cudaPackages`. Leaving it around only causes confusion IMHO.

> Wdyt?

Totally agree on all bullet points!
