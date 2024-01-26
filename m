From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Fri, 26 Jan 2024 00:13:50 +0000
Message-ID: <283777.rc1467099574@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1467095407@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1467095407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1467099574
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,30 +145,49 @@ stdenv.mkDerivation {
> [...]
> -    "-DCMAKE_CXX_COMPILER=${rocmPackages.clr}/bin/hipcc"
> -  ] ++ lists.optionals (cudaPackages.cudaAtLeast "12.0.0") [
> -    (lib.cmakeBool "USE_FORTRAN" false)
> -  ];
> -
> -  buildFlags = [
> -    "magma"
> -    "magma_sparse"

Yes, I believe it was a no-op as the tests were built regardless; they're just never installed.
