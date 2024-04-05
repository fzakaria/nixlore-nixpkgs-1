From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.8.4 -> 3.8.5
Date: Fri, 05 Apr 2024 12:29:56 +0000
Message-ID: <301812.c2039673509@nixpkgs.nixlore.dev>
In-Reply-To: <301812@nixpkgs.nixlore.dev>
References: <301812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301812#issuecomment-2039673509
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python311Packages.rasterio log output:
```
FAILED tests/test_rio_shapes.py::test_shapes_band1_as_mask - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_rio_shapes.py::test_shapes_indent - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_rio_shapes.py::test_shapes_mask_sampling - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_rio_shapes.py::test_shapes_sequence - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_rio_shapes.py::test_shapes - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_rio_shapes.py::test_shapes_mask - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_rio_shapes.py::test_shapes_compact - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_warnings.py::test_no_notgeoref_warning[None-gcps1-None] - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_warnings.py::test_no_notgeoref_warning[transform0-None-None] - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
FAILED tests/test_warnings.py::test_no_notgeoref_warning[None-None-rpcs2] - pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
= 10 failed, 2048 passed, 6 skipped, 16 deselected, 15 xfailed, 7 xpassed, 284 warnings in 170.36s (0:02:50) =
```
* python312Packages.rasterio log output:
```
==================================== ERRORS ====================================
___________________ ERROR collecting tests/test_rio_calc.py ____________________
ImportError while importing test module '/build/source/tests/test_rio_calc.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/fmwqa8nvva4sh18bqayzrilrzxq9fm0f-python3-3.12.2/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_rio_calc.py:4: in <module>
    from rasterio.rio.calc import _chunk_output
/nix/store/vsggvysz3217b2gpwsw80rwmasvd19ig-python3.12-rasterio-1.3.9/lib/python3.12/site-packages/rasterio/rio/calc.py:7: in <module>
    from distutils.version import LooseVersion
E   ModuleNotFoundError: No module named 'distutils'
```
