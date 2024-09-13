From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.can-isotp: init at 2.0.6
Date: Fri, 13 Sep 2024 05:30:11 +0000
Message-ID: <341270.rc1758203152@nixpkgs.nixlore.dev>
In-Reply-To: <341270.r2302148684@nixpkgs.nixlore.dev>
References: <341270@nixpkgs.nixlore.dev> <341270.r2302148684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341270#discussion_r1758203152
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-can-isotp/default.nix b/pkgs/development/python-modules/python-can-isotp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  mypy,
> +  pytestCheckHook,
> +  python-can,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-can-isotp";

```suggestion
  pname = "can-isotp";
```
> Attribute names in python-packages.nix as well as pnames should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz).

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
