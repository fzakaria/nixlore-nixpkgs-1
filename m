From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Tue, 02 Jul 2024 01:44:33 +0000
Message-ID: <323056.rc1661709319@nixpkgs.nixlore.dev>
In-Reply-To: <323056.rc1661618758@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.rc1661618758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661709319
X-GitHub-Login: SomeoneSerge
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

The advantage of `getX` in general is that if we refactor the generator (`cuda-find-redist-features`) and, say, merge `bin` into `out`, the `getBin` consumers don't have to adapt.

`getOutput "static"` specifically is maybe somewhat useless: it allows us either to merge `static` into `out` (why would we; makes more sense to fallback to lib even), or accommodate removing static libraries altogether...  but then there's a matter of limiting the public interface
