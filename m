From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 15:50:48 +0000
Message-ID: <279952.rc1532344559@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1531924900@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1531924900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1532344559
X-GitHub-Login: ConnorBaker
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

Ugh, I need to open another issue to track this.

There are some files/directories in some redists which aren't captured by our current setup, so the only place they exist is in `out`, which serves as the catch all.

I guess the easiest way to find out what those are is to create an assertion that `src` is empty at the end of `postInstall` -- that is, that everything in the redist is in some output.
