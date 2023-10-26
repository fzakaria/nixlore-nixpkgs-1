From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 00:14:59 +0000
Message-ID: <263048.rc1372436534@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372391995@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372391995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372436534
X-GitHub-Login: SomeoneSerge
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

I don't think there are any programs that expect anything about this "key"? As far as I can see, the whole thing ultimately ends up fed into a hash function and used to version the jit cache: https://github.com/openai/triton/blob/2323adb38743384c557a85744d1256892754de28/python/triton/compiler/make_launcher.py#L20
