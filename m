From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dukpy: init at 0.4.0
Date: Sun, 14 Jul 2024 14:32:22 +0000
Message-ID: <326984.rc1677147136@nixpkgs.nixlore.dev>
In-Reply-To: <326984.rc1676999979@nixpkgs.nixlore.dev>
References: <326984@nixpkgs.nixlore.dev> <326984.rc1676999979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326984#discussion_r1677147136
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  propagatedBuildInputs = [ mutf8 ];
> +
> +  pythonImportsCheck = [ "dukpy" ];
> +

I'm getting an ImportError that I don't understand:
```py
python3.12-dukpy> ____________________ ERROR collecting tests/test_evaljs.py _____________________
python3.12-dukpy> ImportError while importing test module '/build/source/tests/test_evaljs.py'.
python3.12-dukpy> Hint: make sure your test modules/packages have valid Python names.
python3.12-dukpy> Traceback:
python3.12-dukpy> /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/importlib/__init__.py:90: in import_module
python3.12-dukpy>     return _bootstrap._gcd_import(name[level:], package, level)
python3.12-dukpy> tests/test_evaljs.py:7: in <module>
python3.12-dukpy>     import dukpy
python3.12-dukpy> dukpy/__init__.py:1: in <module>
python3.12-dukpy>     from .evaljs import evaljs, JSInterpreter
python3.12-dukpy> dukpy/evaljs.py:11: in <module>
python3.12-dukpy>     from . import _dukpy
python3.12-dukpy> E   ImportError: cannot import name '_dukpy' from partially initialized module 'dukpy' (most likely due to a circular import) (/build/source/dukpy/__init__.py)
```
