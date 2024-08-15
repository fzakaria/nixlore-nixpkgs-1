From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-multiversion: init at version 0.2.4
Date: Thu, 15 Aug 2024 09:45:40 +0000
Message-ID: <311589.rc1718199571@nixpkgs.nixlore.dev>
In-Reply-To: <311589.rc1623658433@nixpkgs.nixlore.dev>
References: <311589@nixpkgs.nixlore.dev> <311589.rc1623658433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311589#discussion_r1718199571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-multiversion/default.nix b/pkgs/development/python-modules/sphinx-multiversion/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, sphinx
> +, unittestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-multiversion";
> +  version = "0.2.4";
> +

Yeah, when switching to pyproject = true you need to explictily include setuptools. We want to avoid drawin in implicit things as that caused sneaky setuptools dependencies in many places and breaks things when we fix those small leakages.

so you probably need to set the following:

```
pyproject = true;

build-system = [ setuptools ];
```
