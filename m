From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Mon, 01 Jul 2024 23:07:18 +0000
Message-ID: <323056.rc1661620659@nixpkgs.nixlore.dev>
In-Reply-To: <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661620659
X-GitHub-Login: samuela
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

why is an or necessary here? (i know this logic already existed before, but just curious)
