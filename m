From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 13:40:27 +0000
Message-ID: <279952.rc1463298275@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1462693479@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1462693479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1463298275
X-GitHub-Login: SomeoneSerge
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

1. Thinking locally, yes they should be spliced. The hook is going to reside in the target derivation's `nativeBuildInputs`, so with splicing I expect the hook to be taken from the `buildPackages`. I expect the `backendStdenv` from that splice to contain a compiler for `build->build` instead of `build->host`.
2. Thinking more globally, there are just so many places where we already hard-code the `cc` at evaluation/rendering time: `setupCudaHook`, `nvcc`, `backendStdenv`. This wrong, redundant, complex, and we better choose just one place
