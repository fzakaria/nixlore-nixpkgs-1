From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Fri, 26 Jan 2024 00:54:58 +0000
Message-ID: <283777.rc1467125313@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1467095969@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1467095969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1467125313
X-GitHub-Login: ConnorBaker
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

Ah that's because they require GPU acceleration and I don't remember if we've resolved how to best modify the sandbox during the `checkPhase` to allow that. That's also why the test executables are all put in a `test` output -- they're meant to be run outside of the main build where a GPU is available.

Does that answer your questions?
