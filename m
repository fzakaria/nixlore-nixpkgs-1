From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Fri, 26 Jan 2024 00:16:54 +0000
Message-ID: <283777.rc1467100940@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1467095969@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1467095969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1467100940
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

Your comment is what I had hoped to communicate in the note. The `run_tests.py` script is essentially the entry point for Magma's test suite, but it looks for the test executables in the directory which contains the script.

What I had meant by the note was that running `./result-test/bin/run_tests.py` won't work; one needs to `cd ./result-test/bin && ./run_tests.py`.

Does that make sense? How can I better word that to get it across?
