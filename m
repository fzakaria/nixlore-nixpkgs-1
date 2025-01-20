From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Mon, 20 Jan 2025 06:00:15 +0000
Message-ID: <375186.rc1921836968@nixpkgs.nixlore.dev>
In-Reply-To: <375186.patch.f9c16aa47688@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev> <375186.patch.f9c16aa47688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#discussion_r1921836968
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
> @@ -94,12 +111,33 @@ buildPythonPackage {
> [...]
> +  # * https://github.com/NixOS/nixpkgs/pull/164176#discussion_r828801621
> +  # * https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493852211
> +  # for more info.
> +  postInstall = ''
> +    mkdir -p $out/${python.sitePackages}/jax_cuda12_plugin/cuda/bin
> +    ln -s ${lib.getExe' cudaPackages.cuda_nvcc "ptxas"} $out/${python.sitePackages}/jax_cuda12_plugin/cuda/bin
> +    ln -s ${lib.getExe' cudaPackages.cuda_nvcc "nvlink"} $out/${python.sitePackages}/jax_cuda12_plugin/cuda/bin
> +  '';

This is mostly copied from jax-cuda12-pjrt, with the exception of the nvvm folder. I'm not sure where to put it, because I haven't encountered any errors with it missing.

https://github.com/NixOS/nixpkgs/blob/5df43628fdf08d642be8ba5b3625a6c70731c19c/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix#L64-L69
