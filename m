From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Tue, 02 Jul 2024 01:45:50 +0000
Message-ID: <323056.rc1661710113@nixpkgs.nixlore.dev>
In-Reply-To: <323056.rc1661620659@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.rc1661620659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661710113
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -33,19 +33,15 @@ let
> [...]
> +  cudaComponents = with cudaPackages; [
> +    cuda_cudart # cuda_runtime.h
> +    libcublas
> +    libcurand
> +    cuda_cccl
> +
> +    # cuda_profiler_api.h
> +    (cudaPackages.cuda_profiler_api or cudaPackages.cuda_nvprof)

One of these didn't exist pre cuda-11-something, and I suspect that the other didn't exist in cuda-11-something-plus-one?
