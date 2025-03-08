From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-scatter: init at 2.1.2
Date: Sat, 08 Mar 2025 18:40:58 +0000
Message-ID: <387413.c2708438843@nixpkgs.nixlore.dev>
In-Reply-To: <387413@nixpkgs.nixlore.dev>
References: <387413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387413#issuecomment-2708438843
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made requested changes. I'm now seeing a test error:
```
__________________ ERROR collecting test/test_zero_tensors.py __________________
ImportError while importing test module '/private/tmp/nix-build-python3.12-torch-scatter-2.1.2.drv-0/source/test/test_zero_tensors.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_zero_tensors.py:5: in <module>
    from torch_scatter import (gather_coo, gather_csr, scatter, segment_coo,
torch_scatter/__init__.py:18: in <module>
    raise ImportError(f"Could not find module '{library}_cpu' in "
E   ImportError: Could not find module '_version_cpu' in /private/tmp/nix-build-python3.12-torch-scatter-2.1.2.drv-0/source/torch_scatter
```
which is peculiar to me since I can see in the build logs
```
...
building 'torch_scatter._version_cpu' extension
clang++ -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/g4qcalcnvm5n393xq8p9swxd8rc0xxzj-libxcrypt-4.4.38/include -DWITH_PYTHON -Icsrc -I/nix/store/grsvjaz3l6cvkn8kglgkqp9nklzrs9sk-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include -I/nix/store/grsvjaz3l6cvkn8kglgkqp9nklzrs9sk-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -I/nix/store/grsvjaz3l6cvkn8kglgkqp9nklzrs9sk-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include/TH -I/nix/store/grsvjaz3l6cvkn8kglgkqp9nklzrs9sk-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include/THC -I/nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9/include/python3.12 -c csrc/version.cpp -o build/temp.macosx-11.3-arm64-cpython-312/csrc/version.o -O3 -Wno-sign-compare -arch arm64 -DTORCH_API_INCLUDE_EXTENSION_H -DPYBIND11_COMPILER_TYPE=\"_clang\" -DPYBIND11_STDLIB=\"_libcpp\" -DPYBIND11_BUILD_ABI=\"_cxxabi1002\" -DTORCH_EXTENSION_NAME=_version_cpu -D_GLIBCXX_USE_CXX11_ABI=0 -std=c++17
clang++: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang++ -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/g4qcalcnvm5n393xq8p9swxd8rc0xxzj-libxcrypt-4.4.38/include -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib -L/nix/store/g4qcalcnvm5n393xq8p9swxd8rc0xxzj-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/28g6mnzi8cfzfdyz529n0s94vjhx1ffv-tzdata-2025a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.24-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib -L/nix/store/g4qcalcnvm5n393xq8p9swxd8rc0xxzj-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.6.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/28g6mnzi8cfzfdyz529n0s94vjhx1ffv-tzdata-2025a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.24-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib build/temp.macosx-11.3-arm64-cpython-312/csrc/version.o -L/nix/store/grsvjaz3l6cvkn8kglgkqp9nklzrs9sk-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/lib -L/nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9/lib -lc10 -ltorch -ltorch_cpu -ltorch_python -o build/lib.macosx-11.3-arm64-cpython-312/torch_scatter/_version_cpu.so -s -arch arm64
...
installing to build/bdist.macosx-11.3-arm64/wheel
...
copying build/lib.macosx-11.3-arm64-cpython-312/torch_scatter/_version_cpu.so -> build/bdist.macosx-11.3-arm64/wheel/./torch_scatter
...
running install_egg_info
Copying torch_scatter.egg-info to build/bdist.macosx-11.3-arm64/wheel/./torch_scatter-2.1.2-py3.12.egg-info
running install_scripts
...
adding 'torch_scatter/_version_cpu.so'
...
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built torch_scatter-2.1.2-cp312-cp312-macosx_11_0_arm64.whl
```
Anyone have any ideas?
