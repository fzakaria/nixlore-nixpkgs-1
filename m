From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Thu, 11 Apr 2024 08:21:36 +0000
Message-ID: <291705.rc1560628326@nixpkgs.nixlore.dev>
In-Reply-To: <291705.rc1560047719@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev> <291705.rc1560047719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#discussion_r1560628326
X-GitHub-Login: SomeoneSerge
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

I think before jax we also used to have a bunch of `inherit` statements for different variants of tf. If these are still around, we can keep them at `cudaPackagesGoogle`.

- Ideally we'd build everything with the generic `cudaPackages`
- We make an exception for tf because it's so effed up
- If we can avoid making an exception for a package (e.g. jax) we do

Wdyt?
