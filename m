From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Tue, 20 Feb 2024 21:20:38 +0000
Message-ID: <288857.rc1496527825@nixpkgs.nixlore.dev>
In-Reply-To: <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.patch.1e239b3ae211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1496527825
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -65,25 +71,51 @@ let
> [...]
> -  cudatoolkit_cc_joined = symlinkJoin {
> -    name = "${cudatoolkit.cc.name}-merged";
> +  backend_cc_joined = symlinkJoin {
> +    name = "cuda-cc-joined";
>      paths = [
> -      backendStdenv.cc
> +      effectiveStdenv.cc
>        binutils.bintools # for ar, dwp, nm, objcopy, objdump, strip

Just for awareness (very much out of scope and potentially non-trivial to fix) `binutils` here and `cuda_nvcc.bin` above really should be from `buildPackages`. Our best prospect in the near future is splicing. Since this includes some refactors already, maybe we could mark all of the actually-native tools with a comment.

The motivation is that for somebody not working with cuda actively it's not going to be obvious what cuda_nvcc even is. I suffer from this issue with ROCm actually
