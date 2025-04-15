From: "DarkReaperBoy" <DarkReaperBoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.rapidocr-onnxruntime with CUDA
Date: Tue, 15 Apr 2025 09:54:06 +0000
Message-ID: <388681.c2804492236@nixpkgs.nixlore.dev>
In-Reply-To: <388681@nixpkgs.nixlore.dev>
References: <388681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388681#issuecomment-2804492236
X-GitHub-Login: DarkReaperBoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same. install [open-webui](https://search.nixos.org/packages?channel=unstable&show=open-webui&from=0&size=50&sort=relevance&type=packages&query=open-webui) with [nix-community cachix](https://app.cachix.org/cache/nix-community)
```
# openwebui
services.open-webui.enable = true;
services.open-webui.port = 1339;
```
error logs:
```
error: builder for '/nix/store/dinrc3ys0qj1y3b4pb5fj95skwf4fsby-python3.12-rapidocr-onnxruntime-1.4.4.drv' failed with exit code 134;
       last 25 log lines:
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 341 in from_call
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 241 in call_and_report
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 132 in runtestprotocol
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 113 in pytest_runtest_protocol
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
       >   File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
       >   File "<frozen runpy>", line 88 in _run_code
       >   File "<frozen runpy>", line 198 in _run_module_as_main
       >
       > Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, yaml._yaml, PIL._imaging, PIL._imagingft, pyclipper._pyclipper, shapely.lib, shapely._geos, shapely._geometry_helpers, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md (total: 12)
       > /nix/store/15y9cgcb9yi8hl0vzrm6gvf6pkk79snf-pytest-check-hook/nix-support/setup-hook: line 6:   275 Aborted                 (core dumped) /nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3.12 "${flagsArray[@]}"
       For full logs, run:
         nix log /nix/store/dinrc3ys0qj1y3b4pb5fj95skwf4fsby-python3.12-rapidocr-onnxruntime-1.4.4.drv
------------------------

tests/test_ort.py Fatal Python error: Aborted

Current thread 0x00007ffff7f85740 (most recent call first):
  File "/nix/store/61ry61wfs5xrxxmkgjar7pd7nz4vzma6-python3.12-onnxruntime-1.21.0/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 541 in _create_inference_session
  File "/nix/store/61ry61wfs5xrxxmkgjar7pd7nz4vzma6-python3.12-onnxruntime-1.21.0/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 469 in __init__
  File "/build/source/python/rapidocr_onnxruntime/utils/infer_engine.py", line 43 in __init__
  File "/build/source/python/rapidocr_onnxruntime/ch_ppocr_det/text_detect.py", line 45 in __init__
  File "/build/source/python/rapidocr_onnxruntime/main.py", line 52 in __init__
  File "/build/source/python/tests/test_ort.py", line 39 in test_ort_cuda_warning
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 159 in pytest_pyfunc_call
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 1627 in runtest
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 174 in pytest_runtest_call
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 242 in <lambda>
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 241 in call_and_report
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 132 in runtestprotocol
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 113 in pytest_runtest_protocol
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/7v1n263qhz0mjrbygygd9a21dy3aah73-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/aldsnf9wag98sdh21girchlcxw4nj4ip-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, yaml._yaml, PIL._imaging, PIL._imagingft, pyclipper._pyclipper, shapely.lib, shapely._geos, shapely._geometry_helpers, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md (total: 12)
/nix/store/15y9cgcb9yi8hl0vzrm6gvf6pkk79snf-pytest-check-hook/nix-support/setup-hook: line 6:   275 Aborted                 (core dumped) /nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3.12 "${flagsArray[@]}"
```
also system metadata:
```
nako@nixos /e/nixos> nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                      (base) 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`
```
