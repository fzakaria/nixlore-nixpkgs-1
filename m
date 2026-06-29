From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hebi-py: init at 2.7.9
Date: Mon, 29 Jun 2026 11:16:13 +0000
Message-ID: <351799.c4831860041@nixpkgs.nixlore.dev>
In-Reply-To: <351799@nixpkgs.nixlore.dev>
References: <351799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351799#issuecomment-4831860041
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, the package only fails to build on x86. This is the error, it seems there is some problem with the native library.
```
Check whether the following modules can be imported: hebi
[HEBI Warning] Unable to load (library=hebi).
[HEBI Warning] Candidate libraries attempted (in order):
[HEBI Warning] Candidate 1: /nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/lib/linux_x86_64/libhebi.so.2.15
[HEBI Warning] Candidate 2: /nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/lib/linux_x86_64/libhebi.so.2
[HEBI Warning] Candidate 3: /nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/lib/linux_x86_64/libhebi.so
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/p1nvh89xy9cl1i12zbd1wpmr2yvh7mk7-python3-3.14.6/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 759, in exec_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
  File "/nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/__init__.py", line 10, in <module>
    from ._internal.ffi import loader as __loader
  File "/nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/_internal/ffi/__init__.py", line 1, in <module>
    from .loader import _handle
  File "/nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/_internal/ffi/loader.py", line 240, in <module>
    _handle = _init_libraries()
  File "/nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/_internal/ffi/loader.py", line 234, in _init_libraries
    core_lib, core_loc = _load_core_shared_library()
                         ~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/_internal/ffi/loader.py", line 173, in _load_core_shared_library
    def _load_core_shared_library(): return _load_shared_library('hebi', 'HEBI Core', 'HEBI_C_LIB')
                                            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/q31gyp4hlgagcb07ib47lg55pvvrdq06-python3.14-hebi-py-2.7.9/lib/python3.14/site-packages/hebi/_internal/ffi/loader.py", line 167, in _load_shared_library
    raise RuntimeError('{} library not found'.format(readable_name))
RuntimeError: HEBI Core library not found
```
EDIT: you also need to update the commit message.
