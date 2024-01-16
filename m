From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: __structuredAttrs works with autoPatchelf since #272752
Date: Tue, 16 Jan 2024 20:46:46 +0000
Message-ID: <281376.rc1454012132@nixpkgs.nixlore.dev>
In-Reply-To: <281376.rc1453993164@nixpkgs.nixlore.dev>
References: <281376@nixpkgs.nixlore.dev> <281376.rc1453993164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281376#discussion_r1454012132
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -69,8 +69,8 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
>  
>    cuda_compat = prev.cuda_compat.overrideAttrs (
>      prevAttrs: {
> -      env.autoPatchelfIgnoreMissingDeps =
> -        prevAttrs.env.autoPatchelfIgnoreMissingDeps + " libnvrm_gpu.so libnvrm_mem.so libnvdla_runtime.so";
> +      autoPatchelfIgnoreMissingDeps =
> +        prevAttrs.autoPatchelfIgnoreMissingDeps ++ ["libnvrm_gpu.so" "libnvrm_mem.so" "libnvdla_runtime.so"];

I forgot to format the modified lines with `nixfmt` -- fixed in latest.
