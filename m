From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 24 Oct 2023 23:21:36 +0000
Message-ID: <263048.rc1370925556@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.6d7ae4f4269b@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.6d7ae4f4269b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1370925556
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

To put it another way, is it ever required when using the python modules in `torch.*`? If it's really only required for the c++ stuff, maybe we should put this into `nix-support/propagated-build-inputs` in a separate output. That said, I think at the moment our `torch` isn't very smart about what to put in which output (the c++ dependencies leak into python environments, and python dependencies leak into the c++ dev environments)
