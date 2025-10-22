From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Wed, 22 Oct 2025 22:28:09 +0000
Message-ID: <271762.rc2453492946@nixpkgs.nixlore.dev>
In-Reply-To: <271762.rc2453482620@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev> <271762.rc2453482620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#discussion_r2453492946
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

> gets rebuild reminds me that removing the `stdenv` argument changes the derivation arguments even though the semantics are the same.

That's not the case, `stdenv` was already listed under `cleanAttrs`, so it was never used as an actual derivation attr:
https://github.com/NixOS/nixpkgs/blob/75b33be4e9389d5a818ce77b652f6d8ce6ac75da/pkgs/development/interpreters/python/mk-python-derivation.nix#L100-L113

See my prior comment for why your patch caused rebuilds (TL;DR blame `rec`)
