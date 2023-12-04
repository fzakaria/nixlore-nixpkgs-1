From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable cuDNN & NCCL only if available
Date: Mon, 04 Dec 2023 18:22:52 +0000
Message-ID: <272082.rc1414316697@nixpkgs.nixlore.dev>
In-Reply-To: <272082.patch.5bf016e1e98a@nixpkgs.nixlore.dev>
References: <272082@nixpkgs.nixlore.dev> <272082.patch.5bf016e1e98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272082#discussion_r1414316697
X-GitHub-Login: SomeoneSerge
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

Oof I'm not sure we've got a single autoformatter that would keep this intact. I know pytorch's formatting is mostly manual, but I would prefer if local changes were moving us towards where autoformatters would keep more stuff in place

Would `optionalString cudaSupport && cudaPackages ? cudnn` be too much?
