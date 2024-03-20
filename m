From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 11:31:26 +0000
Message-ID: <279952.rc1531924900@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1531924900
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -195,14 +193,21 @@ backendStdenv.mkDerivation (
>        # Check e.g. with `patchelf --print-rpath path/to/my/binary
>        autoAddDriverRunpath
>        markForCudatoolkitRootHook
> +      # To create fat outputs from each component and find a version of `lndir` built for the host platform.
> +      lndir

I wonder if we should open a parallel PR to delete `lndir` and the fat outputs so we don't have to maintain this or suffer the closure sizes
