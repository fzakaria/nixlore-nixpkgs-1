From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 11:35:22 +0000
Message-ID: <279952.rc1531933067@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1462693479@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1462693479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1531933067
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

We should use the current host's compiler. Then we take the hook from the BuildHost slice, so its "host" is really our "build"
