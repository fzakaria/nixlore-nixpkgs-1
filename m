From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Wed, 28 Feb 2024 02:52:02 +0000
Message-ID: <288829.rc1505265429@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1502674031@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1502674031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1505265429
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -211,12 +205,14 @@ buildPythonPackage {
> [...]
> +  # * https://github.com/NixOS/nixpkgs/pull/164176#discussion_r828801621
> +  # * https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493852211
> +  # for more info.
>    postInstall = lib.optional cudaSupport ''
> -    mkdir -p $out/bin
> -    ln -s ${cudatoolkit}/bin/ptxas $out/bin/ptxas
> +    mkdir -p $out/${python.sitePackages}/jaxlib/cuda/bin
> +    ln -s ${lib.getBin cudaPackagesGoogle.cuda_nvcc}/bin/ptxas $out/${python.sitePackages}/jaxlib/cuda/bin/ptxas

no, it's great! i'm learning new `lib` functions this way!

done in https://github.com/NixOS/nixpkgs/pull/288829/commits/9e8cdafeb8387a8f2bc3179a12d93f184b2347cd
