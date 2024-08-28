From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: fix darwin builds
Date: Wed, 28 Aug 2024 09:32:03 +0000
Message-ID: <337681.c2314815936@nixpkgs.nixlore.dev>
In-Reply-To: <337681@nixpkgs.nixlore.dev>
References: <337681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337681#issuecomment-2314815936
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so, `raylib-python-cffi` requires `raylib` to be built as a static library on macOS, which succeeds but fails later trying to import symbols from GLFW:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyray
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/xnm9sbp02pp2704dvx4kb8g0yxn263pn-python3-3.12.4/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 995, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/d2jz44lcpi7yzqdilqazkgiqi7qyijkm-python3.12-raylib-python-cffi-5.0.0.2/lib/python3.12/site-packages/pyray/__init__.py", line 18, in <module>
    from raylib import rl, ffi
  File "/nix/store/d2jz44lcpi7yzqdilqazkgiqi7qyijkm-python3.12-raylib-python-cffi-5.0.0.2/lib/python3.12/site-packages/raylib/__init__.py", line 15, in <module>
    from ._raylib_cffi import ffi, lib as rl
ImportError: dlopen(/nix/store/d2jz44lcpi7yzqdilqazkgiqi7qyijkm-python3.12-raylib-python-cffi-5.0.0.2/lib/python3.12/site-packages/raylib/_raylib_cffi.abi3.so, 0x0002): symbol not found in flat namespace '_glfwGetProcAddress'
```
At this point, I went to try and check if the static builds of raylib work on their own and they don't, so yeah, I'm not fixing that. They build, don't get me wrong, just trying to link a binary I'm getting (shortened):
```
Undefined symbols for architecture arm64:
  "_glfwCreateStandardCursor", referenced from:
      _SetMouseCursor in libraylib.a(rcore.c.o)
  "_glfwCreateWindow", referenced from:
      _InitPlatform in libraylib.a(rcore.c.o)
  "_glfwDefaultWindowHints", referenced from:
      _InitPlatform in libraylib.a(rcore.c.o)
  "_glfwDestroyWindow", referenced from:
      _ClosePlatform in libraylib.a(rcore.c.o)
      _CloseWindow in libraylib.a(rcore.c.o)
  "_glfwFocusWindow", referenced from:
      _ToggleBorderlessWindowed in libraylib.a(rcore.c.o)
      _SetWindowFocused in libraylib.a(rcore.c.o)
  ...
ld: symbol(s) not found for architecture arm64
```
Any suggestions?
