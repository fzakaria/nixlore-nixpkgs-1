From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 23:00:05 +0000
Message-ID: <268746.rc1399847639@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1399847639
X-GitHub-Login: Madouura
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

Since we're already doing this in this PR, maybe convert the rest of the cmake flags in a separate commit?
Not required at all, just "would be nice."
