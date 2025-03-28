From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nanobind: disable check phase by default
Date: Fri, 28 Mar 2025 11:09:59 +0000
Message-ID: <393250.rc2018452362@nixpkgs.nixlore.dev>
In-Reply-To: <393250.patch.dca06b8c2c3d@nixpkgs.nixlore.dev>
References: <393250@nixpkgs.nixlore.dev> <393250.patch.dca06b8c2c3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393250#discussion_r2018452362
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -49,7 +51,12 @@ buildPythonPackage rec {
> [...]
>  
> -  preCheck = ''
> +  # nanobind check requires heavy dependencies such as tensorflow
> +  # which are less than ideal to be imported in children packages that
> +  # use it as build-system parameter.
> +  doCheck = false;
> +
> +  preCheck = lib.optional doCheck ''

```suggestion
  preCheck = ''
```
This should not be conditioned on `doCheck` either.
Setting `doCheck = false;` in the derivation serves exactly this purpose.
