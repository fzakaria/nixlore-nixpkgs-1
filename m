From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catboost: tweak, fix build
Date: Fri, 03 Jan 2025 19:41:58 +0000
Message-ID: <370663.c2569728137@nixpkgs.nixlore.dev>
In-Reply-To: <370663@nixpkgs.nixlore.dev>
References: <370663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370663#issuecomment-2569728137
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> catboost> Check whether the following modules can be imported: catboost
> catboost> Traceback (most recent call last):
> catboost>   File "<string>", line 1, in <module>
> catboost>   File "<string>", line 1, in <lambda>
> catboost>   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
> catboost>     return _bootstrap._gcd_import(name[level:], package, level)
> catboost>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> catboost>   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
> catboost>   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
> catboost>   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
> catboost>   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
> catboost>   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
> catboost>   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
> catboost>   File "/nix/store/m65h8awffiai2snjag7pjilq09kz75rw-python3.12-catboost-1.2.7/lib/python3.12/site-packages/catboost/__init__.py", line 1, in <module>
> catboost>     from .core import (
> catboost>   File "/nix/store/m65h8awffiai2snjag7pjilq09kz75rw-python3.12-catboost-1.2.7/lib/python3.12/site-packages/catboost/core.py", line 45, in <module>
> catboost>     from .plot_helpers import save_plot_file, try_plot_offline, OfflineMetricVisualizer
> catboost>   File "/nix/store/m65h8awffiai2snjag7pjilq09kz75rw-python3.12-catboost-1.2.7/lib/python3.12/site-packages/catboost/plot_helpers.py", line 5, in <module>
> catboost>     from . import _catboost
> catboost>   File "_catboost.pyx", line 1, in init _catboost
> catboost> ValueError: numpy.dtype size changed, may indicate binary incompatibility. Expected 96 from C header, got 88 from PyObject
> ```
Try to `rm -rf catboost` in `preCheck`.
This happens sometimes with python package: it will import the module from the source files instead of the installed package.
