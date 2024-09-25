From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ngs-tools, python312Packages.ngs-tools: init at 1.8.5
Date: Wed, 25 Sep 2024 00:22:01 +0000
Message-ID: <344240.rc1774247740@nixpkgs.nixlore.dev>
In-Reply-To: <344240.patch.717e1a409d60@nixpkgs.nixlore.dev>
References: <344240@nixpkgs.nixlore.dev> <344240.patch.717e1a409d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344240#discussion_r1774247740
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  typing-extensions,
> +  setuptools-scm,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ngs-tools";
> +  version = "1.8.5";
> +  format = "setuptools";

```suggestion
	pyproject = true;
```
Please add `pyproject = true;` and `build-system = [ setuptools ];` to avoid the legacy setuptools build.

> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py. When set to false, you can use the existing [hooks](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#setup-hooks) or provide your own logic to build the package. This can be useful for packages that don't support the pyproject format. When unset, the legacy setuptools hooks are used for backwards compatibility.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
