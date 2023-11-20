From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Mon, 20 Nov 2023 22:45:08 +0000
Message-ID: <268746.rc1399838088@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.1e33c8819f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1399838088
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -164,7 +161,11 @@ stdenv.mkDerivation {
> [...]
>      maintainers = with maintainers; [ connorbaker ];
> -    # CUDA and ROCm are mutually exclusive
> -    broken = cudaSupport && rocmSupport || cudaSupport && strings.versionOlder cudaVersion "9";
> +
> +    # Cf. https://bitbucket.org/icl/magma/src/fcfe5aa61c1a4c664b36a73ebabbdbab82765e9f/CMakeLists.txt#lines-20
> +    broken =
> +      !(cudaSupport || rocmSupport) # At least one back-end enabled
> +      || (cudaSupport && rocmSupport) # Mutually exclusive

See previous comment.
We can get rid of this with ``gpuBackend`` or something to that flavor.
