From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.bitsandbytes
Date: Mon, 08 Jul 2024 18:21:56 +0000
Message-ID: <325609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325609
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
NIXPKGS_ALLOW_UNFREE=1 nix-shell -p 'python311Packages.bitsandbytes'
```
### Build log
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/j7613gwnhflnc6hyvxr6lvnd3x48bc5m-python3.11-bitsandbytes-0.42.0/lib/python3.11/site-packages/bitsandbytes/__init__.py", line 16, in <module>
    from .nn import modules
  File "/nix/store/j7613gwnhflnc6hyvxr6lvnd3x48bc5m-python3.11-bitsandbytes-0.42.0/lib/python3.11/site-packages/bitsandbytes/nn/__init__.py", line 6, in <module>
    from .triton_based_modules import SwitchBackLinear, SwitchBackLinearGlobal, SwitchBackLinearVectorwise, StandardLinear
  File "/nix/store/j7613gwnhflnc6hyvxr6lvnd3x48bc5m-python3.11-bitsandbytes-0.42.0/lib/python3.11/site-packages/bitsandbytes/nn/triton_based_modules.py", line 8, in <module>
    from bitsandbytes.triton.dequantize_rowwise import dequantize_rowwise
  File "/nix/store/j7613gwnhflnc6hyvxr6lvnd3x48bc5m-python3.11-bitsandbytes-0.42.0/lib/python3.11/site-packages/bitsandbytes/triton/dequantize_rowwise.py", line 10, in <module>
    import triton
  File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/__init__.py", line 8, in <module>
    from .runtime import (
  File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/runtime/__init__.py", line 1, in <module>
    from .autotuner import (Autotuner, Config, Heuristics, OutOfResources, autotune,
  File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/runtime/autotuner.py", line 8, in <module>
    from .jit import KernelInterface
  File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/runtime/jit.py", line 14, in <module>
    from ..common.backend import get_backend, path_to_ptxas
  File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/common/__init__.py", line 1, in <module>
    from .build import _build, cuda_include_dir, libcuda_dirs
ImportError: cannot import name '_build' from 'triton.common.build' (/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/common/build.py)
error: builder for '/nix/store/f1k1z6j56s0qf2pal5k7bycf7ybvyifs-python3.11-bitsandbytes-0.42.0.drv' failed with exit code 1;
       last 10 log lines:
       >     from .runtime import (
       >   File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/runtime/__init__.py", line 1, in <module>
       >     from .autotuner import (Autotuner, Config, Heuristics, OutOfResources, autotune,
       >   File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/runtime/autotuner.py", line 8, in <module>
       >     from .jit import KernelInterface
       >   File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/runtime/jit.py", line 14, in <module>
       >     from ..common.backend import get_backend, path_to_ptxas
       >   File "/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/common/__init__.py", line 1, in <module>
       >     from .build import _build, cuda_include_dir, libcuda_dirs
       > ImportError: cannot import name '_build' from 'triton.common.build' (/nix/store/0ggxhg7260p9d1fgdq4bsg97xgd4rmc7-python3.11-triton-2.1.0/lib/python3.11/site-packages/triton/common/build.py)
       For full logs, run 'nix log /nix/store/f1k1z6j56s0qf2pal5k7bycf7ybvyifs-python3.11-bitsandbytes-0.42.0.drv'.
```
### Additional context

Commit fe220a6 seems likely to have broken the build for bitsandbytes.

### Notify maintainers

@bcdarwin @samuela @SomeoneSerge

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-101-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/mnt/data/home/HammillC/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325609
