From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmcv: fix build with CUDA support
Date: Tue, 08 Oct 2024 21:23:39 +0000
Message-ID: <346358.rc1792527837@nixpkgs.nixlore.dev>
In-Reply-To: <346358.rc1791806562@nixpkgs.nixlore.dev>
References: <346358@nixpkgs.nixlore.dev> <346358.rc1791806562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346358#discussion_r1792527837
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -102,12 +81,23 @@ buildPythonPackage rec {
> [...]
> +      with cudaPackages;
> +      [
> +        cuda_cudart # cuda_runtime.h
> +        cuda_cccl # <thrust/*>
> +        libcublas # cublas_v2.h
> +        libcusolver # cusolverDn.h
> +        libcusparse # cusparse.h
> +      ]

i tried that but then i get
```
<command-line>: fatal error: cuda_runtime.h: No such file or directory
```
