From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sismic: init at 1.6.6
Date: Sun, 18 Aug 2024 12:37:59 +0000
Message-ID: <335556.rc1720967582@nixpkgs.nixlore.dev>
In-Reply-To: <335556.patch.15ef46e148d0@nixpkgs.nixlore.dev>
References: <335556@nixpkgs.nixlore.dev> <335556.patch.15ef46e148d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335556#discussion_r1720967582
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sismic/default.nix b/pkgs/development/python-modules/sismic/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  schema,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sismic";
> +  version = "1.6.6";
> +  build-system = [ setuptools ];

```suggestion
  version = "1.6.6";
  pyproject = true;

  build-system = [ setuptools ];
```
Please add `pyproject = true` to avoid the legacy setuptools build.
> pyproject: Whether the pyproject format should be used. 
...
When unset, the legacy setuptools hooks are used for backwards compatibility.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
