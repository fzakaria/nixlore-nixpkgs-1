From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 13:23:53 +0000
Message-ID: <263048.rc1371757761@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1370925556@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1370925556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1371757761
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -344,17 +344,15 @@ in buildPythonPackage rec {
> [...]
>      # the following are required for tensorboard support
>      pillow six future tensorboard protobuf
> +
> +    # ROCm build and `torch.compile` requires openai-triton
> +    openai-triton
> +
> +    # torch/csrc requires `pybind11` at runtime
> +    pybind11

What do I need to `import` and call to reproduce the error?
