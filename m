From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Fri, 26 Jan 2024 01:24:29 +0000
Message-ID: <283777.rc1467138607@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1467095969@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1467095969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1467138607
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,30 +145,49 @@ stdenv.mkDerivation {
> [...]
> -    "magma_sparse"
> +    (strings.cmakeFeature "CMAKE_C_COMPILER" "${rocmPackages.clr}/bin/hipcc")
> +    (strings.cmakeFeature "CMAKE_CXX_COMPILER" "${rocmPackages.clr}/bin/hipcc")
>    ];
>  
> +  # Magma doesn't have a test suite we can easily run, just loose executables.
> +  # NOTE: The python script `run_tests.py` requires you to be in the same directory as the test
> +  # executables. That means `cd`'ing into `$test/bin/` before running it.

Ah ok so the matter of how `run_tests.py` is configured is besides the point then? No way to run GPU tests in `checkPhase` for now anyways.
