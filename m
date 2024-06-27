From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Thu, 27 Jun 2024 20:07:59 +0000
Message-ID: <319711.rc1657754968@nixpkgs.nixlore.dev>
In-Reply-To: <319711.patch.c48a0d3f92d6@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev> <319711.patch.c48a0d3f92d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#discussion_r1657754968
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -80,24 +73,104 @@
> [...]
> +    cudaMajorMinorVersion
> +    cudaOlder
> +    libcublas
> +    libcufft
> +    libcurand
> +    libcusolver
> +    libcusparse
> +    nccl

Honestly, I think in this case `with;` and `cudaPackages.${name}` are more reasonable
