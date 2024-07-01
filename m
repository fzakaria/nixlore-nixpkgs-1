From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Mon, 01 Jul 2024 23:03:20 +0000
Message-ID: <323056.rc1661618758@nixpkgs.nixlore.dev>
In-Reply-To: <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.patch.82018339bd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661618758
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -101,12 +101,12 @@ let
> [...]
> +    name = "cuda-merged";
>      paths = [
> -      cudaPackages.cudatoolkit
> -      cudaPackages.cuda_cudart
> -      cudaPackages.cuda_cudart.static
> +      (lib.getBin (cudaPackages.cuda_nvcc.__spliced.buildHost or cudaPackages.cuda_nvcc))
> +      (lib.getLib cudaPackages.cuda_cudart)
> +      (lib.getOutput "static" cudaPackages.cuda_cudart)

what's the advantage of `(lib.getOutput "static" cudaPackages.cuda_cudart)` over `cudaPackages.cuda_cudart.static`?
