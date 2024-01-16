From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: __structuredAttrs works with autoPatchelf since #272752
Date: Tue, 16 Jan 2024 20:30:31 +0000
Message-ID: <281376.rc1453993164@nixpkgs.nixlore.dev>
In-Reply-To: <281376.patch.c86b13ed6db7@nixpkgs.nixlore.dev>
References: <281376@nixpkgs.nixlore.dev> <281376.patch.c86b13ed6db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281376#discussion_r1453993164
X-GitHub-Login: SomeoneSerge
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

Does nixfmt not expand this?
