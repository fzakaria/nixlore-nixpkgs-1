From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pynvml: 11.5.3 -> 12.0.0
Date: Tue, 21 Jan 2025 23:25:00 +0000
Message-ID: <375418.c2605944905@nixpkgs.nixlore.dev>
In-Reply-To: <375418@nixpkgs.nixlore.dev>
References: <375418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375418#issuecomment-2605944905
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build `github:nixos/nixpkgs/refs/pull/375418/merge#python312Packages.pynvml.tests.tester-nvmlInit.gpuCheck` on any of my cuda machines
```
test-cuda> building '/nix/store/qkg0fxck37iwa2g2c8bav1z16kmvr8yn-test-cuda.drv'
test-cuda> Traceback (most recent call last):
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 2249, in _LoadNvmlLibrary
test-cuda>     nvmlLib = CDLL("libnvidia-ml.so.1")
test-cuda>               ^^^^^^^^^^^^^^^^^^^^^^^^^
test-cuda>   File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/ctypes/__init__.py", line 379, in __init__
test-cuda>     self._handle = _dlopen(self._name, mode)
test-cuda>                    ^^^^^^^^^^^^^^^^^^^^^^^^^
test-cuda> OSError: libnvidia-ml.so.1: cannot open shared object file: No such file or directory
test-cuda>
test-cuda> During handling of the above exception, another exception occurred:
test-cuda>
test-cuda> Traceback (most recent call last):
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 2252, in _LoadNvmlLibrary
test-cuda>     nvmlLib = CDLL("/run/opengl-driver/lib/libnvidia-ml.so.1")
test-cuda>               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test-cuda>   File "/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/python3.12/ctypes/__init__.py", line 379, in __init__
test-cuda>     self._handle = _dlopen(self._name, mode)
test-cuda>                    ^^^^^^^^^^^^^^^^^^^^^^^^^
test-cuda> OSError: /run/opengl-driver/lib/libnvidia-ml.so.1: cannot open shared object file: No such file or directory
test-cuda>
test-cuda> During handling of the above exception, another exception occurred:
test-cuda>
test-cuda> Traceback (most recent call last):
test-cuda>   File "/nix/store/pqkh8jbzcakk3s78mp3syvkkwqniirma-tester-cuda/bin/tester-cuda", line 3, in <module>
test-cuda>     nvsmi = nvidia_smi.getInstance()
test-cuda>             ^^^^^^^^^^^^^^^^^^^^^^^^
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml_utils/smi.py", line 389, in getInstance
test-cuda>     nvidia_smi()
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml_utils/smi.py", line 404, in __init__
test-cuda>     nvidia_smi.__handles = nvidia_smi.__initialize_nvml()
test-cuda>                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml_utils/smi.py", line 409, in __initialize_nvml
test-cuda>     nvmlInit()
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 2220, in nvmlInit
test-cuda>     nvmlInitWithFlags(0)
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 2203, in nvmlInitWithFlags
test-cuda>     _LoadNvmlLibrary()
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 2254, in _LoadNvmlLibrary
test-cuda>     _nvmlCheckReturn(NVML_ERROR_LIBRARY_NOT_FOUND)
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 979, in _nvmlCheckReturn
test-cuda>     raise NVMLError(ret)
test-cuda> pynvml.NVMLError_LibraryNotFound: NVML Shared Library Not Found
test-cuda> Exception ignored in: <function nvidia_smi.__del__ at 0x7ffff702e3e0>
test-cuda> Traceback (most recent call last):
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml_utils/smi.py", line 421, in __del__
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 2265, in nvmlShutdown
test-cuda>   File "/nix/store/jn132z0yxvxk1fnkz5nfrd7d6584pvq3-python3-3.12.8-env/lib/python3.12/site-packages/pynvml.py", line 994, in _nvmlGetFunctionPointer
test-cuda> pynvml.NVMLError_Uninitialized: Uninitialized
```
