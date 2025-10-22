From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 21:51:34 +0000
Message-ID: <271762.rc2453431715@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2453304493@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2453304493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453431715
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -45,21 +45,42 @@ let
> [...]
>  
> +  overrideStdenvCompat =
> +    f:
> +    lib.setFunctionArgs (
> +      args:
> +      if args ? stdenv then
> +        # TODO: warn that `args ? stdenv` is deprecated (once in-tree usage is migrated)
> +        f.override { stdenv = args.stdenv; } args

> shows 14 relevant results.
>
> It should be an easy tree-wide migration.

I assume that intersects well with the rebuilds on https://github.com/NixOS/nixpkgs/pull/454428:

Current rebuilds

- [opensplatWithCuda](https://search.nixos.org/packages?channel=unstable&show=opensplatWithCuda&from=0&size=50&sort=relevance&type=packages&query=opensplatWithCuda)
- [python312Packages.cupy](https://search.nixos.org/packages?channel=unstable&show=python312Packages.cupy&from=0&size=50&sort=relevance&type=packages&query=python312Packages.cupy)
- [python312Packages.dmt-core](https://search.nixos.org/packages?channel=unstable&show=python312Packages.dmt-core&from=0&size=50&sort=relevance&type=packages&query=python312Packages.dmt-core)
- [python312Packages.torchWithCuda](https://search.nixos.org/packages?channel=unstable&show=python312Packages.torchWithCuda&from=0&size=50&sort=relevance&type=packages&query=python312Packages.torchWithCuda)
- [python312Packages.verilogae](https://search.nixos.org/packages?channel=unstable&show=python312Packages.verilogae&from=0&size=50&sort=relevance&type=packages&query=python312Packages.verilogae)
- [python313Packages.cupy](https://search.nixos.org/packages?channel=unstable&show=python313Packages.cupy&from=0&size=50&sort=relevance&type=packages&query=python313Packages.cupy)
- [python313Packages.dmt-core](https://search.nixos.org/packages?channel=unstable&show=python313Packages.dmt-core&from=0&size=50&sort=relevance&type=packages&query=python313Packages.dmt-core)
- [python313Packages.torchWithCuda](https://search.nixos.org/packages?channel=unstable&show=python313Packages.torchWithCuda&from=0&size=50&sort=relevance&type=packages&query=python313Packages.torchWithCuda)
- [python313Packages.verilogae](https://search.nixos.org/packages?channel=unstable&show=python313Packages.verilogae&from=0&size=50&sort=relevance&type=packages&query=python313Packages.verilogae)
- [webmacs](https://search.nixos.org/packages?channel=unstable&show=webmacs&from=0&size=50&sort=relevance&type=packages&query=webmacs)
- [xpraWithNvenc](https://search.nixos.org/packages?channel=unstable&show=xpraWithNvenc&from=0&size=50&sort=relevance&type=packages&query=xpraWithNvenc)

Grep
```sh
$ find -type f -name "*.nix" \
        -exec grep -q buildPython {} \; \
        -exec grep -q "stdenv =" {} \; \
        -print
./pkgs/by-name/xp/xpra/package.nix
./pkgs/development/python-modules/cupy/default.nix
./pkgs/development/python-modules/jaxlib/default.nix
./pkgs/development/python-modules/llama-cpp-python/default.nix
./pkgs/development/python-modules/openusd/default.nix
./pkgs/development/python-modules/python-mapnik/default.nix
./pkgs/development/python-modules/tensorflow/default.nix
./pkgs/development/python-modules/torch/source/default.nix
./pkgs/development/python-modules/torchaudio/default.nix
./pkgs/development/python-modules/torchvision/default.nix
./pkgs/development/python-modules/verilogae/default.nix
./pkgs/development/python-modules/vllm/default.nix
./pkgs/development/python-modules/warp-lang/default.nix
./pkgs/development/python-modules/xformers/default.nix
./pkgs/top-level/all-packages.nix
./pkgs/top-level/python-packages.nix
```
