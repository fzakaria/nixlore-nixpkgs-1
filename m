From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 22:51:46 +0000
Message-ID: <263048.rc1372397440@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372391995@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372391995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372397440
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -57,6 +59,16 @@ buildPythonPackage rec {
> [...]
> +    # This allows us to ensure compatibility with other derivations
> +    # that may have `openai-cuda` or `cudaPackages` as an input
> +    # Check this every update of (this package's version of) cudaPackages and this derivation!
> +    # (`cudaPackages_12_0.cuda_nvcc`) `ptxas --version | md5sum`
> +    (substituteAll {
> +      src = ./0000-strip-and-replace-ptxas.patch;
> +      ptxas_version = "0afa0fd697019085a7525fcab2503fcf";
> +    })

Yes, that's why I just kept the current patch. (and avoided a mass rebuild)
