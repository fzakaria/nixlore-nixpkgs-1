From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 22:21:57 +0000
Message-ID: <271762.rc2453482620@nixpkgs.nixlore.dev>
In-Reply-To: <271762.patch.7cf8ffb32a4e@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.patch.7cf8ffb32a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453482620
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -275,14 +275,12 @@ let
> [...]
> -buildPythonPackage rec {
> +buildPythonPackage.override { stdenv = stdenv'; } rec {
>    pname = "torch";
>    # Don't forget to update torch-bin to the same version.
>    version = "2.8.0";
>    pyproject = true;
>  
> -  stdenv = stdenv';

Interestingly, this seems to have triggered a rebuild:

 Changed packages (4)
- [nixpkgs-manual](https://search.nixos.org/packages?channel=unstable&show=nixpkgs-manual&from=0&size=50&sort=relevance&type=packages&query=nixpkgs-manual)
- [opensplatWithCuda](https://search.nixos.org/packages?channel=unstable&show=opensplatWithCuda&from=0&size=50&sort=relevance&type=packages&query=opensplatWithCuda)
- [python312Packages.torchWithCuda](https://search.nixos.org/packages?channel=unstable&show=python312Packages.torchWithCuda&from=0&size=50&sort=relevance&type=packages&query=python312Packages.torchWithCuda)
- [python313Packages.torchWithCuda](https://search.nixos.org/packages?channel=unstable&show=python313Packages.torchWithCuda&from=0&size=50&sort=relevance&type=packages&query=python313Packages.torchWithCuda)

Looks like `stdenv` was being accessed via `rec` before, so other uses need to be updated to explicitly use `stdenv'`, e.g.:

- https://github.com/ShamrockLee/nixpkgs/blob/54170644c9a252b078994022a4a8a7063c4d51b9/pkgs/development/python-modules/torch/source/default.nix#L321
- https://github.com/ShamrockLee/nixpkgs/blob/54170644c9a252b078994022a4a8a7063c4d51b9/pkgs/development/python-modules/torch/source/default.nix#L374
- https://github.com/ShamrockLee/nixpkgs/blob/54170644c9a252b078994022a4a8a7063c4d51b9/pkgs/development/python-modules/torch/source/default.nix#L458
- ...etc
