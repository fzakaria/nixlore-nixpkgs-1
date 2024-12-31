From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix cross build for various python packages
Date: Tue, 31 Dec 2024 12:54:17 +0000
Message-ID: <369631.rc1900100343@nixpkgs.nixlore.dev>
In-Reply-To: <369631.patch.e71af63875c8@nixpkgs.nixlore.dev>
References: <369631@nixpkgs.nixlore.dev> <369631.patch.e71af63875c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369631#discussion_r1900100343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contourpy/default.nix b/pkgs/development/python-modules/contourpy/default.nix

Breaks `contourpy.tests`, which imports the build config:
```
contourpy> ==================================== ERRORS ====================================
contourpy> ________________ ERROR collecting tests/test_bokeh_renderer.py _________________
contourpy> ImportError while importing test module '/build/source/tests/test_bokeh_renderer.py'.
contourpy> Hint: make sure your test modules/packages have valid Python names.
contourpy> Traceback:
contourpy> /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py:90: in import_module
contourpy>     return _bootstrap._gcd_import(name[level:], package, level)
contourpy> tests/test_bokeh_renderer.py:11: in <module>
contourpy>     from contourpy.util.data import random
contourpy> /nix/store/rybc7g4yr60h4fcfdhkl4w6r5yyf2klm-python3.12-contourpy-1.3.0/lib/python3.12/site-packages/contourpy/util/__init__.py:3: in <module>
contourpy>     from contourpy.util._build_config import build_config
contourpy> E   ModuleNotFoundError: No module named 'contourpy.util._build_config'
contourpy> _________________ ERROR collecting tests/test_build_config.py __________________
contourpy> ImportError while importing test module '/build/source/tests/test_build_config.py'.
contourpy> Hint: make sure your test modules/packages have valid Python names.
contourpy> Traceback:
contourpy> /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py:90: in import_module
contourpy>     return _bootstrap._gcd_import(name[level:], package, level)
contourpy> tests/test_build_config.py:5: in <module>
contourpy>     from contourpy.util import build_config
contourpy> /nix/store/rybc7g4yr60h4fcfdhkl4w6r5yyf2klm-python3.12-contourpy-1.3.0/lib/python3.12/site-packages/contourpy/util/__init__.py:3: in <module>
contourpy>     from contourpy.util._build_config import build_config
contourpy> E   ModuleNotFoundError: No module named 'contourpy.util._build_config'
contourpy> ____________________ ERROR collecting tests/test_filled.py _____________________
contourpy> ImportError while importing test module '/build/source/tests/test_filled.py'.
contourpy> Hint: make sure your test modules/packages have valid Python names.
contourpy> Traceback:
contourpy> /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py:90: in import_module
contourpy>     return _bootstrap._gcd_import(name[level:], package, level)
contourpy> tests/test_filled.py:12: in <module>
contourpy>     from contourpy.util.data import random, simple
contourpy> /nix/store/rybc7g4yr60h4fcfdhkl4w6r5yyf2klm-python3.12-contourpy-1.3.0/lib/python3.12/site-packages/contourpy/util/__init__.py:3: in <module>
contourpy>     from contourpy.util._build_config import build_config
contourpy> E   ModuleNotFoundError: No module named 'contourpy.util._build_config'
contourpy> _____________________ ERROR collecting tests/test_lines.py _____________________
contourpy> ImportError while importing test module '/build/source/tests/test_lines.py'.
contourpy> Hint: make sure your test modules/packages have valid Python names.
contourpy> Traceback:
contourpy> /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py:90: in import_module
contourpy>     return _bootstrap._gcd_import(name[level:], package, level)
contourpy> tests/test_lines.py:10: in <module>
contourpy>     from contourpy.util.data import random, simple
contourpy> /nix/store/rybc7g4yr60h4fcfdhkl4w6r5yyf2klm-python3.12-contourpy-1.3.0/lib/python3.12/site-packages/contourpy/util/__init__.py:3: in <module>
contourpy>     from contourpy.util._build_config import build_config
contourpy> E   ModuleNotFoundError: No module named 'contourpy.util._build_config'
contourpy> ___________________ ERROR collecting tests/test_renderer.py ____________________
contourpy> ImportError while importing test module '/build/source/tests/test_renderer.py'.
contourpy> Hint: make sure your test modules/packages have valid Python names.
contourpy> Traceback:
contourpy> /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py:90: in import_module
contourpy>     return _bootstrap._gcd_import(name[level:], package, level)
contourpy> tests/test_renderer.py:10: in <module>
contourpy>     from contourpy.util.data import random, simple
contourpy> /nix/store/rybc7g4yr60h4fcfdhkl4w6r5yyf2klm-python3.12-contourpy-1.3.0/lib/python3.12/site-packages/contourpy/util/__init__.py:3: in <module>
contourpy>     from contourpy.util._build_config import build_config
contourpy> E   ModuleNotFoundError: No module named 'contourpy.util._build_config'
contourpy> =============================== warnings summary ===============================
contourpy> tests/test_config.py:38
contourpy>   /build/source/tests/test_config.py:38: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
contourpy>     @pytest.mark.flaky(reruns=1, condition=platform.python_implementation().startswith("PyPy"))
contourpy> 
contourpy> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
contourpy> =========================== short test summary info ============================
contourpy> ERROR tests/test_bokeh_renderer.py
contourpy> ERROR tests/test_build_config.py
contourpy> ERROR tests/test_filled.py
contourpy> ERROR tests/test_lines.py
contourpy> ERROR tests/test_renderer.py
contourpy> !!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
contourpy> ========================= 1 warning, 5 errors in 0.86s =========================
```
