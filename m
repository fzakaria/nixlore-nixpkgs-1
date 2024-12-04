From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint-odoo: init at 9.3.3
Date: Wed, 04 Dec 2024 13:08:20 +0000
Message-ID: <295564.rc1869463539@nixpkgs.nixlore.dev>
In-Reply-To: <295564.patch.d05ab5da322f@nixpkgs.nixlore.dev>
References: <295564@nixpkgs.nixlore.dev> <295564.patch.d05ab5da322f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295564#discussion_r1869463539
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-odoo/default.nix b/pkgs/development/python-modules/pylint-odoo/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "OCA";
> +    repo = "pylint-odoo";
> +    rev = "v${version}";
> +    hash = "sha256-MXhQO7TsqL+rufI531nHiw4YZhJqZZFk3SAcGk0tl+g=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook

```suggestion
```
We no longer need to add `pythonRelaxDepsHook` explicitly.

> For ease of use, both buildPythonPackage and buildPythonApplication will automatically add pythonRelaxDepsHook if either pythonRelaxDeps or pythonRemoveDeps is specified.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
