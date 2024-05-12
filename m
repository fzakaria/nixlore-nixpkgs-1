From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dask-yarn: mark as unsupported on python 3.12
Date: Sun, 12 May 2024 03:50:00 +0000
Message-ID: <310935.rc1597544918@nixpkgs.nixlore.dev>
In-Reply-To: <310935.patch.ff97cbbef989@nixpkgs.nixlore.dev>
References: <310935@nixpkgs.nixlore.dev> <310935.patch.ff97cbbef989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310935#discussion_r1597544918
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-yarn/default.nix b/pkgs/development/python-modules/dask-yarn/default.nix
> @@ -16,7 +17,9 @@ buildPythonPackage rec {
>    version = "0.9";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.7";
> +  # Not compatible with python 3.12
> +  # AttributeError: module 'configparser' has no attribute 'SafeConfigParser'. Did you mean: 'RawConfigParser'?
> +  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";

```suggestion
  disabled = pythonOlder "3.7";
  postPatch = "rm versioneer.py";
  build-system = [ versioneer ];
```
