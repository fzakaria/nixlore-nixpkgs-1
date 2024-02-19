From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Mon, 19 Feb 2024 01:52:01 +0000
Message-ID: <288829.rc1493919983@nixpkgs.nixlore.dev>
In-Reply-To: <288829.patch.2f4ac6f80307@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.patch.2f4ac6f80307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493919983
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -211,12 +206,14 @@ buildPythonPackage {
> [...]
> +  # * https://github.com/NixOS/nixpkgs/pull/164176#discussion_r828801621
> +  # * https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493852211
> +  # for more info.
>    postInstall = lib.optional cudaSupport ''
> -    mkdir -p $out/bin
> -    ln -s ${cudatoolkit}/bin/ptxas $out/bin/ptxas
> +    mkdir -p $out/${python.sitePackages}/jaxlib/cuda/bin
> +    ln -s ${cudaPackagesGoogle.cuda_nvcc.bin}/bin/ptxas $out/${python.sitePackages}/jaxlib/cuda/bin/ptxas

Nit: let's not constrain our future self and use `getBin`
