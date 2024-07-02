From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Tue, 02 Jul 2024 15:19:22 +0000
Message-ID: <323056.rc1662736945@nixpkgs.nixlore.dev>
In-Reply-To: <323056.rc1661618314@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.rc1661618314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1662736945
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

> { cudaPackages.foo.lib } it will not pull in any static archives IIUC?

Yes, and you can still do that (but better use `getLib` to allow us shuffling outputs around). However, it's damn annoying to list multiple outputs and in practice people don't, they do silly symlinkJoins because using split outputs seems more complicated than it is.

With `propagatedBuildInputs` it should be much easier
