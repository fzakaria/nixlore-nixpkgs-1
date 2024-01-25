From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Thu, 25 Jan 2024 14:45:03 +0000
Message-ID: <283777.rc1466480928@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1466480519@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1466480519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1466480928
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,21 +128,25 @@ stdenv.mkDerivation {
> [...]
> -    "-DCMAKE_CUDA_ARCHITECTURES=${cudaArchitecturesString}"
> -    "-DMIN_ARCH=${minArch}" # Disarms magma's asserts
> -    "-DCMAKE_C_COMPILER=${backendStdenv.cc}/bin/cc"
> -    "-DCMAKE_CXX_COMPILER=${backendStdenv.cc}/bin/c++"
> +    (strings.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
> +    (strings.cmakeFeature "MIN_ARCH" minArch) # Disarms magma's asserts
> +    (strings.cmakeFeature "CMAKE_C_COMPILER" "${backendStdenv.cc}/bin/cc")
> +    (strings.cmakeFeature "CMAKE_CXX_COMPILER" "${backendStdenv.cc}/bin/c++")

Also, doesn't our setup hook already set that?
