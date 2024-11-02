From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: 2024.2.0 -> 2024.4.1
Date: Sat, 02 Nov 2024 15:56:32 +0000
Message-ID: <331423.c2453030530@nixpkgs.nixlore.dev>
In-Reply-To: <331423@nixpkgs.nixlore.dev>
References: <331423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331423#issuecomment-2453030530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `python311Packages.openvino` due to the default Python leaking in.
```pytb
Check whether the following modules can be imported: openvino openvino.runtime
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/xscbbcx260v1d9libcrc472jwx210bc0-python3-3.11.10/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/scb3pvjj7zzh5acjsh8gw5zb5mcxp887-python3.11-openvino-2024.4.1/lib/python3.11/site-packages/openvino/__init__.py", line 21, in <module>
    from openvino import runtime as runtime
  File "/nix/store/scb3pvjj7zzh5acjsh8gw5zb5mcxp887-python3.11-openvino-2024.4.1/lib/python3.11/site-packages/openvino/runtime/__init__.py", line 8, in <module>
    from openvino._pyopenvino import get_version
ImportError: Python version mismatch: module was compiled for Python 3.12, but the interpreter version is incompatible: 3.11.10 (main, Sep  7 2024, 01:03:31) [GCC 13.3.0].
