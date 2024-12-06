From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hebi-py: init at 2.7.9
Date: Fri, 06 Dec 2024 06:00:53 +0000
Message-ID: <351799.rc1872648904@nixpkgs.nixlore.dev>
In-Reply-To: <351799@nixpkgs.nixlore.dev>
References: <351799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351799#discussion_r1872648904
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hebi/default.nix b/pkgs/development/python-modules/hebi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchPypi,
> +  setuptools,
> +  numpy,
> +  pyyaml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hebi";

```suggestion
  pname = "hebi-py";
```
https://pypi.org/project/hebi-py/

> Attribute names in python-packages.nix as well as pnames should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz). If necessary, pname has to be given a different value within fetchPypi.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
