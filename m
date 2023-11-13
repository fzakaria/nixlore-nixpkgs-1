From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Mon, 13 Nov 2023 14:59:13 +0000
Message-ID: <267209.rc1391231824@nixpkgs.nixlore.dev>
In-Reply-To: <267209.rc1391227185@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev> <267209.rc1391227185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#discussion_r1391231824
X-GitHub-Login: Madouura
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

I think we can do that.
I prefer ``enableTriton``, since it's possible it might be used for more than just ``torch.compile`` now or in the future.
I also think it would be best to enable it by default (or in this case, all but darwin) - There's no reason to exclude ``torch.compile`` by default.
