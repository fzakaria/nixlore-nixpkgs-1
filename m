From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Tue, 02 Jul 2024 04:21:34 +0000
Message-ID: <323056.rc1661804700@nixpkgs.nixlore.dev>
In-Reply-To: <323056.rc1661618314@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.rc1661618314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661804700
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

> which rendered the effort futile: a store path that references libcudart.so through the symlink farm ends up pulling the .as in.

This behavior only happens when the symlink farm includes static stuff though, right? Eg if I do `symlinkJoin { cudaPackages.foo.lib }` it will not pull in any static archives IIUC?

> The build closure expands, huge (it'll include static archives). The runtime closure, however, retains references to .libs but not to .devs and .statics. My expectation: runtime closures shrink.

I see. Smaller runtime closures are always welcome.
