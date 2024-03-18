From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] git-filter-repo: fix broken --help option
Date: Mon, 18 Mar 2024 14:39:50 +0000
Message-ID: <288999.rc1528695694@nixpkgs.nixlore.dev>
In-Reply-To: <288999.patch.f3fbb9d016f3@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev> <288999.patch.f3fbb9d016f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999#discussion_r1528695694
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
> @@ -1,14 +1,18 @@
> [...]
> +, writeScript
>  }:
>  
>  buildPythonPackage rec {
>    pname = "git-filter-repo";
>    version = "2.38.0";
> +  docs_version = "01ead411966a83dfcfb35f9d2e8a9f7f215eaa65";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Could you please replace `format` with `pyproject` to avoid the legacy build?

> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py. 
When unset, the legacy setuptools hooks are used for backwards compatibility.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
