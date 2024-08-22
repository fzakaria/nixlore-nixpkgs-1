From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vunit: init at 4.7.0
Date: Thu, 22 Aug 2024 13:59:05 +0000
Message-ID: <336227.rc1727117673@nixpkgs.nixlore.dev>
In-Reply-To: <336227.r2254601102@nixpkgs.nixlore.dev>
References: <336227@nixpkgs.nixlore.dev> <336227.r2254601102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336227#discussion_r1727117673
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vunit/default.nix b/pkgs/development/python-modules/vunit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pythonOlder,
> +  pytestCheckHook,
> +  colorama,
> +  ghdl,
> +  ...
> +}:
> +buildPythonPackage rec {
> +  pname = "vunit_hdl";

```suggestion
  pname = "vunit-hdl";
```
Please canonicalize pname.

> Attribute names in python-packages.nix as well as pnames should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz). If necessary, pname has to be given a different value within fetchPypi.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
