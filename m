From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 03:51:11 +0000
Message-ID: <279952.rc1462693479@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.cd632d812adc@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.cd632d812adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1462693479
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -1,74 +1,74 @@
> [...]
> +        substitutions = {
> +          # Required in addition to ccRoot as otherwise bin/gcc is looked up
> +          # when building CMakeCUDACompilerId.cu
> +          ccFullPath = "${backendStdenv.cc}/bin/${backendStdenv.cc.targetPrefix}c++";
> +          # Point NVCC at a compatible compiler
> +          ccRoot = "${backendStdenv.cc}";
> +          setupCudaHook = placeholder "out";
> +        };

TODO @ConnorBaker

Are these correct? Do we need to use a spliced version? Unclear whether `makeSetupHook` does anything on the backend to draw these from `buildPackages` (`pkgsBuildHost`) or uses the default `pkgs` (`pkgsHostTarget`).
