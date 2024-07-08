From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.cvxpy: 1.4.3 -> 1.5.2
Date: Mon, 08 Jul 2024 12:57:02 +0000
Message-ID: <325493.c2214006112@nixpkgs.nixlore.dev>
In-Reply-To: <325493@nixpkgs.nixlore.dev>
References: <325493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325493#issuecomment-2214006112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Current issue (`scs` not building)

- The build phase of `scs` requires `numpy >=2`.
- At the same time, we cannot have `numpy_2` in `dependencies` as it would lead to many collisions with other python packages that propagate `numpy` (i.e. v1.xx)

However, naively adding `numpy_2` to `build-inputs` and `numpy` in `dependencies` leads to a failure of the `importsCheckPhase`:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: scs

A module that was compiled using NumPy 1.x cannot be run in
NumPy 2.0.0 as it may crash. To support both 1.x and 2.x
versions of NumPy, modules must be compiled with NumPy 2.0.
Some module may need to rebuild instead e.g. with 'pybind11>=2.12'.

If you are a user of the module, the easiest solution will be to
downgrade to 'numpy<2' or try to upgrade the affected module.
We expect that some modules will need time to support NumPy 2.

Traceback (most recent call last):  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/5dsxqpwq55zp1q067938jnzifkv2amgq-python3.11-scs-3.2.6/lib/python3.11/site-packages/scs/__init__.py", line 3, in <module>
    from scipy import sparse
  File "/nix/store/5hm7542sdrcmny8ski2a3nckmspfcv78-python3.11-scipy-1.14.0/lib/python3.11/site-packages/scipy/__init__.py", line 134, in __getattr__
    return _importlib.import_module(f'scipy.{name}')
  File "/nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/5hm7542sdrcmny8ski2a3nckmspfcv78-python3.11-scipy-1.14.0/lib/python3.11/site-packages/scipy/sparse/__init__.py", line 294, in <module>
    from ._csr import *
  File "/nix/store/5hm7542sdrcmny8ski2a3nckmspfcv78-python3.11-scipy-1.14.0/lib/python3.11/site-packages/scipy/sparse/_csr.py", line 11, in <module>
    from ._sparsetools import (csr_tocsc, csr_tobsr, csr_count_blocks,
Traceback (most recent call last):
  File "/nix/store/scmvsl83ff74vksp77k47wzyky77qmsz-python3.11-numpy-2.0.0/lib/python3.11/site-packages/numpy/core/_multiarray_umath.py", line 44, in __getattr__
    raise ImportError(msg)
ImportError: 
A module that was compiled using NumPy 1.x cannot be run in
NumPy 2.0.0 as it may crash. To support both 1.x and 2.x
versions of NumPy, modules must be compiled with NumPy 2.0.
Some module may need to rebuild instead e.g. with 'pybind11>=2.12'.

If you are a user of the module, the easiest solution will be to
downgrade to 'numpy<2' or try to upgrade the affected module.
We expect that some modules will need time to support NumPy 2.


Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/5dsxqpwq55zp1q067938jnzifkv2amgq-python3.11-scs-3.2.6/lib/python3.11/site-packages/scs/__init__.py", line 3, in <module>
    from scipy import sparse
  File "/nix/store/5hm7542sdrcmny8ski2a3nckmspfcv78-python3.11-scipy-1.14.0/lib/python3.11/site-packages/scipy/__init__.py", line 134, in __getattr__
    return _importlib.import_module(f'scipy.{name}')
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hyppxdhgqx7nbg394j97yhmi6vizl074-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5hm7542sdrcmny8ski2a3nckmspfcv78-python3.11-scipy-1.14.0/lib/python3.11/site-packages/scipy/sparse/__init__.py", line 294, in <module>
    from ._csr import *
  File "/nix/store/5hm7542sdrcmny8ski2a3nckmspfcv78-python3.11-scipy-1.14.0/lib/python3.11/site-packages/scipy/sparse/_csr.py", line 11, in <module>
    from ._sparsetools import (csr_tocsc, csr_tobsr, csr_count_blocks,
ImportError: numpy.core.multiarray failed to import
```
