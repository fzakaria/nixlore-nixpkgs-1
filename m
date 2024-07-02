From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Tue, 02 Jul 2024 01:36:46 +0000
Message-ID: <323056.rc1661704783@nixpkgs.nixlore.dev>
In-Reply-To: <323056.rc1661618314@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.rc1661618314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661704783
X-GitHub-Login: SomeoneSerge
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

We invested an effort into splitting the outputs, but then we had a ton of packages use the symlink farm from `$out` which rendered the effort futile: a store path that references `libcudart.so` through the symlink farm ends up pulling the `.a`s in.

What you see in the highlighted diff instead is inputs that `mkDerivation` automatically resolves into the (small) `dev` outputs which _propagate_ all other outputs. The build closure expands, huge (it'll include static archives). The runtime closure, however, retains references to `.lib`s but not to `.dev`s and `.static`s. My expectation: runtime closures shrink.
