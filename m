From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 19 Jul 2024 14:38:40 +0000
Message-ID: <328258.rc1684481014@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683555693@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683555693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1684481014
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -62,51 +78,42 @@ buildPythonPackage rec {
> [...]
>      (lib.optionals cudaSupport (
>        with cudaPackages;
>        [
> -        cuda_cudart # cuda_runtime.h, -lcudart
> -        cuda_cccl # <thrust/*>
> -        libcusparse # cusparse.h
> -        libcublas # cublas_v2.h
> +        cudatoolkit

so I'm not sure which of the redist packages are needed here, nor how to tell vllm where to find them. I suspect I would need to do a symlinkJoin of all the redist packages and use that as CUDA_HOME? I'm not sure when I will have time to figure this out so if anyone has the drive to take a crack at it, it would get done faster.
