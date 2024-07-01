From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Mon, 01 Jul 2024 23:02:25 +0000
Message-ID: <323056.rc1661618314@nixpkgs.nixlore.dev>
In-Reply-To: <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661618314
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
> @@ -47,12 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        cuda_cudart.dev
> -        cuda_cudart.lib
> -        cuda_cudart.static
> -        libcublas.dev
> -        libcublas.lib
> +        cuda_cccl
> +        cuda_cudart
> +        libcublas

I'm confused, quite possibly out of the loop on this: Why are we going back to the coarse outputs? Didn't we recently invest effort into splitting these outputs?
