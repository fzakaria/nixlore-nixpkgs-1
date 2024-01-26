From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Fri, 26 Jan 2024 00:18:45 +0000
Message-ID: <283777.rc1467101756@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1467093714@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1467093714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1467101756
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,30 +145,49 @@ stdenv.mkDerivation {
> [...]
> +    (strings.cmakeFeature "CMAKE_C_FLAGS" "-DADD_")
> +    (strings.cmakeFeature "CMAKE_CXX_FLAGS" "-DADD_")
> +    (strings.cmakeFeature "FORTRAN_CONVENTION" "-DADD_")
>    ] ++ lists.optionals cudaSupport [
> -    "-DCMAKE_CUDA_ARCHITECTURES=${cudaArchitecturesString}"
> -    "-DMIN_ARCH=${minArch}" # Disarms magma's asserts
> -    "-DCMAKE_C_COMPILER=${backendStdenv.cc}/bin/cc"
> -    "-DCMAKE_CXX_COMPILER=${backendStdenv.cc}/bin/c++"

Correct -- the setup hook we get by virtue of including `cuda_nvcc` in `nativeBuildInputs` handles that for us: https://github.com/NixOS/nixpkgs/blob/8f2a52aaf681eb66cd20beb1d648c9f1a9fddf9f/pkgs/development/cuda-modules/setup-hooks/setup-cuda-hook.sh#L58-L96.
