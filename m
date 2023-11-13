From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Mon, 13 Nov 2023 14:56:29 +0000
Message-ID: <267209.rc1391227185@nixpkgs.nixlore.dev>
In-Reply-To: <267209.patch.e3d4beac9df5@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev> <267209.patch.e3d4beac9df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#discussion_r1391227185
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -356,12 +356,11 @@ in buildPythonPackage rec {
> [...]
> -    # ROCm build and `torch.compile` requires openai-triton
> -    openai-triton
> -
>      # torch/csrc requires `pybind11` at runtime
>      pybind11
>    ]
> +  # ROCm build and `torch.compile` requires openai-triton
> +  ++ lib.optionals (!stdenv.isDarwin) [ openai-triton ]

What do you think about https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1806066394
