From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sun, 09 Feb 2025 05:19:43 +0000
Message-ID: <364362.rc1948011264@nixpkgs.nixlore.dev>
In-Reply-To: <364362.rc1947912734@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.rc1947912734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1948011264
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn-frontend/default.nix b/pkgs/development/cuda-modules/cudnn-frontend/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +      "samples"
> +      "tests"
> +    ];
> +
> +  nativeBuildInputs = [
> +    autoAddDriverRunpath # Needed for samples because it links against CUDA::cuda_driver
> +    cmake
> +    cuda_cccl

Good catch! Yes, we can put `cuda_cccl` in `buildInputs` -- I just tried building with it that way and it worked.
