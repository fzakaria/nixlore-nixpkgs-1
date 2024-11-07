From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Thu, 07 Nov 2024 15:10:50 +0000
Message-ID: <323382.rc1832850781@nixpkgs.nixlore.dev>
In-Reply-To: <323382.patch.3dac6fb3618c@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.patch.3dac6fb3618c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1832850781
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # This package needs cmake, but it is not the default builder
> +  dontUseCmakeConfigure = true;
> +
> +  buildInputs = [ mozjpeg ];
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ python3Packages.cffi ];
> +

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
For some reason, this fails with an error:
```
==================================== ERRORS ====================================
_________________ ERROR collecting tests/test_mozjpeg_opti.py __________________
ImportError while importing test module '/build/mozjpeg-lossless-optimization-1.1.3/tests/test_mozjpeg_opti.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/cfvxmzfd7fsndmcdfg6hdyhj5ag9xhcw-python3-3.12.7/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_mozjpeg_opti.py:3: in <module>
    import mozjpeg_lossless_optimization
mozjpeg_lossless_optimization/__init__.py:1: in <module>
    from .mozjpeg_opti import optimize
mozjpeg_lossless_optimization/mozjpeg_opti.py:1: in <module>
    from ._mozjpeg_opti import lib, ffi
E   ModuleNotFoundError: No module named 'mozjpeg_lossless_optimization._mozjpeg_opti'
=========================== short test summary info ============================
ERROR tests/test_mozjpeg_opti.py
```
The module imports fine in a normal Python environment though.
