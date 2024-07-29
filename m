From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 29 Jul 2024 14:25:17 +0000
Message-ID: <328247.rc1695335233@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1695335233
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -139,40 +89,38 @@ buildPythonPackage rec {
> [...]
> +    CXX = "${cudaPackages.backendStdenv.cc}/bin/c++";
> +
> +    TRITON_PTXAS_PATH = lib.getExe' cudaPackages.cuda_nvcc "ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
> +    TRITON_CUOBJDUMP_PATH = cudaPackages.cuda_cuobjdump;
> +    TRITON_NVDISASM_PATH = cudaPackages.cuda_nvdisasm;
> +    TRITON_CUDACRT_PATH = cudaPackages.cuda_nvcc;
> +    TRITON_CUDART_PATH = cudaPackages.cuda_cudart;
> +    TRITON_CUPTI_PATH = cudaPackages.cuda_cupti;

Are these actually used? As is these expand into the near-empty `.out` outputs
