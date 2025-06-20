From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Fri, 20 Jun 2025 16:20:21 +0000
Message-ID: <406568.rc2159331659@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2152516486@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2152516486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2159331659
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -1,69 +1,195 @@
> [...]
> -    callPackage { inherit cudaPackages; };
> +  mypkg = callPackage { cudaPackages = cudaPackages_12_2; };
>  }
>  ```
> -The CUDA NVCC compiler requires flags to determine which hardware you
> -want to target for in terms of SASS (real hardware) or PTX (JIT kernels).
> +::: {.important}
> +Overriding the CUDA package set used by a package may cause inconsistencies, since the override does not affect dependencies of the package. As a result, it is easy to end up with a package which uses a different CUDA package set than its dependencies. If at all possible, it is recommended to change the default CUDA package set globally, to ensure a consistent environment.

Fixed in latest
