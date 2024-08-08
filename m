From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Thu, 08 Aug 2024 00:41:30 +0000
Message-ID: <333086.rc1708238516@nixpkgs.nixlore.dev>
In-Reply-To: <333086.patch.851c274158c0@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev> <333086.patch.851c274158c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#discussion_r1708238516
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/senf/default.nix b/pkgs/development/python-modules/senf/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  fetchPypi,
> +  lib,
> +  python,
> +}:
> +buildPythonPackage rec {
> +  pname = "senf";
> +  version = "1.5.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
and add `setuptools` to `build-system` to avoid the legacy build.

> pyproject: Whether the pyproject format should be used. As all other formats are deprecated, you are recommended to set this to true. When you do so, pypaBuildHook will be used, and you can add the required build dependencies from build-system.requires to build-system. Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py. When set to false, you can use the existing [hooks](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#setup-hooks) or provide your own logic to build the package. This can be useful for packages that don't support the pyproject format. When unset, the legacy setuptools hooks are used for backwards compatibility.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
