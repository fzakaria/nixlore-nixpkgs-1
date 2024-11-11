From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 11 Nov 2024 08:07:28 +0000
Message-ID: <354969.rc1836103840@nixpkgs.nixlore.dev>
In-Reply-To: <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1836103840
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -87,10 +88,17 @@ let
> [...]
> -      (lib.getBin (cudaPackages.cuda_nvcc.__spliced.buildHost or cudaPackages.cuda_nvcc))
> -    ];
> +    paths =
> +      map lib.getLib [
> +        cudaPackages.cuda_cudart
> +        cudaPackages.cuda_cudart.stubs
> +        cudaPackages.libcublas
> +        cudaPackages.cuda_cccl.dev

When I checked the `/nix/store`, I noticed there's no lib directory under cuda_cccl or cuda_cudart. That's why I'm using `cuda_cccl.dev` and `cuda_cccl.stubs` instead. Did I misunderstand the purpose of `lib.getLib` here?
