From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Wed, 24 Jul 2024 14:56:31 +0000
Message-ID: <328247.rc1689972212@nixpkgs.nixlore.dev>
In-Reply-To: <328247.rc1689966125@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.rc1689966125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1689972212
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -159,20 +113,16 @@ buildPythonPackage rec {
> [...]
> -      mkdir -p $PWD/triton/third_party/cuda/bin
> -      ln -s ${ptxas} $PWD/triton/third_party/cuda/bin
> +      export TRITON_PTXAS_PATH=${ptxas}
> +      export TRITON_CUOBJDUMP_PATH=${cudaPackages.cuda_cuobjdump}
> +      export TRITON_NVDISASM_PATH=${cudaPackages.cuda_nvdisasm}
> +      export TRITON_CUDACRT_PATH=${cudaPackages.cuda_nvcc}
> +      export TRITON_CUDART_PATH=${cudaPackages.cuda_cudart}
> +      export TRITON_CUPTI_PATH=${cudaPackages.cuda_cupti}

It did compile, and it worked. Hmm but it could be the case the wanned getLib or getDev. I'm unsure.
