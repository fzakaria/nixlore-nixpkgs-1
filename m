From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 20:33:07 +0000
Message-ID: <263048.rc1372296195@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1370925556@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1370925556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372296195
X-GitHub-Login: Madouura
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

I think that would be good.
I'm hesitant to do that however in this PR, since the goal of this PR is to fix everything.
I'll look into doing that in a separate PR, since it will likely require me changing more than a few packages to account for the change.
