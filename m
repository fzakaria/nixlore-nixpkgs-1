From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable cuDNN & NCCL only if available
Date: Mon, 04 Dec 2023 18:49:55 +0000
Message-ID: <272082.rc1414343273@nixpkgs.nixlore.dev>
In-Reply-To: <272082.rc1414316697@nixpkgs.nixlore.dev>
References: <272082@nixpkgs.nixlore.dev> <272082.rc1414316697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272082#discussion_r1414343273
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -210,13 +207,14 @@ in buildPythonPackage rec {
> [...]
> -    export CUDNN_LIB_DIR=${cudnn.lib}/lib
>      export CUPTI_INCLUDE_DIR=${cudaPackages.cuda_cupti.dev}/include
>      export CUPTI_LIBRARY_DIR=${cudaPackages.cuda_cupti.lib}/lib
> -  '' + lib.optionalString rocmSupport ''
> +  '' + lib.optionalString (cudaPackages ? cudnn) ''
> +    export CUDNN_INCLUDE_DIR=${cudnn.dev}/include
> +    export CUDNN_LIB_DIR=${cudnn.lib}/lib
> +  '') + lib.optionalString rocmSupport ''

Not at all! Fixed in the latest.
