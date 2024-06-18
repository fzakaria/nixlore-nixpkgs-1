From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Tue, 18 Jun 2024 13:51:11 +0000
Message-ID: <319786.rc1644507160@nixpkgs.nixlore.dev>
In-Reply-To: <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1644507160
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    cython
> +    pip
> +  ];
> +
> +  buildInputs = [
> +    cudaPackages.cudatoolkit

Please use `cudaPackages.nvcc`, `cudaPackages.cuda_cudart`, and so on.
ref. https://github.com/NixOS/nixpkgs/issues/232501

e.g.
```nix
  nativeBuildInputs = lib.optionals cudaSupport [ cudaPackages.nvcc ];

  buildInputs = lib.optionals cudaSupport (with cudaPackages; [
    cuda_cudart
    ...
  ]);
```
