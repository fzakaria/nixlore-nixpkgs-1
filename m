From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 11:13:14 +0000
Message-ID: <268746.rc1400417564@nixpkgs.nixlore.dev>
In-Reply-To: <268746.rc1399847639@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.rc1399847639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400417564
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -133,18 +130,18 @@ stdenv.mkDerivation {
>  
>    cmakeFlags = [
>      "-DGPU_TARGET=${gpuTargetString}"
> +    (lib.cmakeBool "MAGMA_ENABLE_CUDA" cudaSupport)
> +    (lib.cmakeBool "MAGMA_ENABLE_HIP" rocmSupport)

Agreed, but I'd like to keep the diff small
