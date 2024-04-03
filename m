From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Wed, 03 Apr 2024 04:38:57 +0000
Message-ID: <298388.rc1548901614@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545508699@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545508699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1548901614
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rccl/default.nix b/pkgs/development/rocm-modules/6/rccl/default.nix
> @@ -65,7 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Really strange behavior, `#!/usr/bin/env perl` should work...
>      substituteInPlace CMakeLists.txt \
> -      --replace "\''$ \''${hipify-perl_executable}" "${perl}/bin/perl ${hipify}/bin/hipify-perl"
> +      --replace "\''$ \''${hipify-perl_executable}" "${perl}/bin/perl ${hipify}/bin/hipify-perl" \
> +      --replace-warn "-parallel-jobs=12" "-parallel-jobs=1" \
> +      --replace-warn "-parallel-jobs=16" "-parallel-jobs=1"

To respect `NIX_BUILD_CORES`. If not changed, the HIP compiler would launch 12 (or 16) threads _for each build job_ to compile GPU architectures in parallel. This cause the actual cores usage to be `NIX_BUILD_CORES`*12 or *16, which would likely cause memory issues. By setting them to 1 (which is the default), we restore the compiler back to the default behavior and therefore adhere to `NIX_BUILD_CORES`, preventing surprising CPU and memory usage when building.
