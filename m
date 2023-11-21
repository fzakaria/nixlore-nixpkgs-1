From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 09:03:33 +0000
Message-ID: <268746.rc1400237714@nixpkgs.nixlore.dev>
In-Reply-To: <268746.rc1399838088@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.rc1399838088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400237714
X-GitHub-Login: SomeoneSerge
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

I'd actually much rather keep `broken` because I don't feel sufficiently familiar with magma to attempt constraining the user in what they can try and achieve with overrides. With `broken` we just signal we expect certain configurations of inputs to fail everything else being constant
