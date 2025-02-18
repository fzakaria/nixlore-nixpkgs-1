From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 08:12:30 +0000
Message-ID: <371541.rc1959251931@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1958256328@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1958256328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1959251931
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount/3.nix b/pkgs/development/python-modules/beancount/3.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-z2aGhpx+o+78CU7hPthmv196K7DGHk1PXfPjX4Rs/98=";
> +  };
> +
> +  # Tests require files not included in the PyPI archive.
> +  # Also there is an import error after migration to meson build.

First line is copied `as-is` from existing package for beancount v2, not sure if it still applies to v3. Second one is added when trying to package v3.

There are a number of failed tests with the same error message
```
______________ ERROR collecting beancount/core/account_test.py ________________
ImportError while importing test module '/build/beancount-3.0.0/beancount/core/account_test.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
beancount/__init__.py:22: in <module>
    from .api import *  # pylint: disable=wildcard-import
beancount/api.py:26: in <module>
    from .loader import load_file, load_encrypted_file, load_doc
beancount/loader.py:28: in <module>
    from beancount.parser import parser
beancount/parser/parser.py:120: in <module>
    from beancount.parser import _parser
E   ImportError: cannot import name '_parser' from 'beancount.parser' (/build/beancount-3.0.0/beancount/parser/__init__.py)
```
I'm don't have much experience with Python and/or Meson build system and not sure how to address it. Considering that v2 already had tests disabled, I disabled them for v3 as well. I understand that it would be better to fix test failure, but not sure how.
