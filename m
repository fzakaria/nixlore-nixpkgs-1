From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nanobind: disable check phase by default
Date: Thu, 27 Mar 2025 18:08:24 +0000
Message-ID: <393250.rc2017356953@nixpkgs.nixlore.dev>
In-Reply-To: <393250.patch.dca06b8c2c3d@nixpkgs.nixlore.dev>
References: <393250@nixpkgs.nixlore.dev> <393250.patch.dca06b8c2c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393250#discussion_r2017356953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -61,7 +68,7 @@ buildPythonPackage rec {
>      make -j $NIX_BUILD_CORES
>    '';
>  
> -  nativeCheckInputs =
> +  nativeCheckInputs = lib.optionals doCheck (

```suggestion
  nativeCheckInputs = (
```
This is what is preventing the checks to be run.
