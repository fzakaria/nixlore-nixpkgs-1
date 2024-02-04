From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Sun, 04 Feb 2024 18:48:48 +0000
Message-ID: <283777.rc1477420745@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1477062710@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1477062710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1477420745
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,30 +145,53 @@ stdenv.mkDerivation {
> [...]
>  
>    cmakeFlags = [
> -    "-DGPU_TARGET=${gpuTargetString}"
> -    (lib.cmakeBool "MAGMA_ENABLE_CUDA" cudaSupport)
> -    (lib.cmakeBool "MAGMA_ENABLE_HIP" rocmSupport)
> -  ] ++ lists.optionals static [
> -    "-DBUILD_SHARED_LIBS=OFF"
> +    (strings.cmakeFeature "GPU_TARGET" gpuTargetString)

Cons of referencing `strings`: this way `strings` can't be private anymore, `lib` has to have `strings`; we can't move `cmakeBool` out of `strings`
Cons of referencing `lib.${name}`: we postulate the existence of the fat/throw all-in `lib`, we can't generally call the recipes with a smaller `lib`

Consistency-wise, my impression is that it's more common in Nixpkgs to use `lib`; inside `cuda-modules/`, it's more frequent to see `lists.${name}`, `strings.${name}` since recently; I personally don't care much
