From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Wed, 10 Jul 2024 15:34:26 +0000
Message-ID: <324672.rc1672527189@nixpkgs.nixlore.dev>
In-Reply-To: <324672.rc1671280458@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev> <324672.rc1671280458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#discussion_r1672527189
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -89,6 +90,7 @@ buildPythonPackage rec {
>  
>    NVCC = "${lib.getExe cudaPackages.cuda_nvcc}"; # FIXME: splicing/buildPackages
>    CUDA_PATH = "${cudatoolkit-joined}";
> +  #LDFLAGS = "-L${cudaPackages.cuda_cudart}/lib/stubs";

comment removed, I think we're good to go.
