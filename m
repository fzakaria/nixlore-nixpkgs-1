From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Tue, 05 Dec 2023 19:18:34 +0000
Message-ID: <272063.rc1416172664@nixpkgs.nixlore.dev>
In-Reply-To: <272063.patch.9cc210a7839f@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev> <272063.patch.9cc210a7839f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#discussion_r1416172664
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7318,9 +7318,13 @@ with pkgs;
> [...]
>    cudaPackages_12 = cudaPackages_12_0;
>  
> +  # Use the older cudaPackages for tensorflow and jax, as determined by cudnn
> +  # compatibility: https://www.tensorflow.org/install/source#gpu
> +  cudaPackagesGoogle = cudaPackages_11;
> +
>    # TODO: try upgrading once there is a cuDNN release supporting CUDA 12. No
>    # such cuDNN release as of 2023-01-10.

Remove this as we're doing the bump here
