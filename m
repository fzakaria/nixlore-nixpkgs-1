From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hurry-filesize: init at 0.9
Date: Fri, 08 Mar 2024 01:14:23 +0000
Message-ID: <294132.rc1517044577@nixpkgs.nixlore.dev>
In-Reply-To: <294132.patch.e5693c35e1f7@nixpkgs.nixlore.dev>
References: <294132@nixpkgs.nixlore.dev> <294132.patch.e5693c35e1f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294132#discussion_r1517044577
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hurry-filesize/default.nix b/pkgs/development/python-modules/hurry-filesize/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +, pythonOlder
> +
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hurry.filesize";

```suggestion
  pname = "hurry-filesize";
```
Please use `-` instead.

> Attribute names in python-packages.nix as well as pnames should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz). If necessary, pname has to be given a different value within fetchPypi.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
