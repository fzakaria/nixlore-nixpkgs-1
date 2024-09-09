From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: replace pythonImportCheck(s) with pythonImportsCheck
Date: Mon, 09 Sep 2024 17:51:49 +0000
Message-ID: <340818.c2338727510@nixpkgs.nixlore.dev>
In-Reply-To: <340818@nixpkgs.nixlore.dev>
References: <340818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340818#issuecomment-2338727510
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python311Packages.pyfunctional
- python311Packages.pyfunctional.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.pyfunctional
- python312Packages.pyfunctional.dist
- python312Packages.vllm
- python312Packages.vllm.dist

  16 packages built:

- python311Packages.geoparquet
- python311Packages.geoparquet.dist
- python311Packages.outlines
- python311Packages.outlines.dist
- python311Packages.pyairports
- python311Packages.pyairports.dist
- python311Packages.python-ffmpeg
- python311Packages.python-ffmpeg.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pyairports
- python312Packages.pyairports.dist
- python312Packages.python-ffmpeg
- python312Packages.python-ffmpeg.dist

## errors

  pyfunctional logs:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfunctional
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/pgb120fb7srbh418v4i2a70aq1w9dawd-python3-3.12.5/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'pyfunctional'
```
  vllm logs:
```
No ROCm runtime is found, using ROCM_HOME='/nix/store/1w7sl37p0xrf6i7m4jzwd6nyqhbg5a8l-clr-6.0.2'
<string>:65: RuntimeWarning: Failed to embed commit hash:
[Errno 2] No such file or directory: 'git'
Traceback (most recent call last):
  File "/nix/store/513rk7p8n17499jglnavq46pkz5k1ab3-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_>
    main()
  File "/nix/store/513rk7p8n17499jglnavq46pkz5k1ab3-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_>
    json_out['return_val'] = hook(**hook_input['kwargs'])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/513rk7p8n17499jglnavq46pkz5k1ab3-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_>
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 327,>
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 297,>
    self.run_setup()
  File "/nix/store/llgbdr264r5ih0d19ii7k5c1ankxh9sv-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 313,>
    exec(code, locals())
  File "<string>", line 472, in <module>
  File "<string>", line 393, in get_vllm_version
RuntimeError: Unknown runtime environment

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```
