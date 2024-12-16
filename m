From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: fix maturin error when cross building
Date: Mon, 16 Dec 2024 11:08:41 +0000
Message-ID: <365571.c2545319629@nixpkgs.nixlore.dev>
In-Reply-To: <365571@nixpkgs.nixlore.dev>
References: <365571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365571#issuecomment-2545319629
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong approach as it breaks all python modules which depend on maturin for every python version except 3.12, e.g:
```
% nix-build . --no-out-link --fallback -A pkgs.python311Packages.rpds-py
building '/nix/store/fafsfprl0lh9chmb3jz4sa0lsj59dacp-python3.11-rpds-py-0.18.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/0arv7031bghh6pygkzvlsfic7q7zc5zx-rpds_py-0.18.1.tar.gz
source root is rpds_py-0.18.1
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/w2gkimiy6xvhabhgwnrvircpgk7a8v10-rpds-py-0.18.1-vendor.tar.gz
Finished cargoSetupPostUnpackHook
setting SOURCE_DATE_EPOCH to timestamp 1715001514 of file rpds_py-0.18.1/tests/test_queue.py
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/rpds_py-0.18.1/Cargo.lock and /build/rpds-py-0.18.1-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing maturinBuildHook
maturinBuildHook flags: --jobs=16 --interpreter=python3.12 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/rpds_py-0.18.1/dist
📦 Including license file "/build/rpds_py-0.18.1/LICENSE"
🔗 Found pyo3 bindings
🐍 Found CPython 3.12
📡 Using build options features from pyproject.toml
   Compiling target-lexicon v0.12.9
   Compiling once_cell v1.18.0
   Compiling autocfg v1.1.0
   Compiling proc-macro2 v1.0.66
   Compiling libc v0.2.147
   Compiling unicode-ident v1.0.11
   Compiling parking_lot_core v0.9.8
   Compiling cfg-if v1.0.0
   Compiling smallvec v1.11.0
   Compiling portable-atomic v1.6.0
   Compiling heck v0.4.1
   Compiling scopeguard v1.1.0
   Compiling static_assertions v1.1.0
   Compiling triomphe v0.1.9
   Compiling indoc v2.0.4
   Compiling unindent v0.2.3
   Compiling archery v1.2.0
   Compiling lock_api v0.4.10
   Compiling memoffset v0.9.0
   Compiling rpds v1.1.0
   Compiling quote v1.0.31
   Compiling pyo3-build-config v0.20.3
   Compiling syn v2.0.32
   Compiling parking_lot v0.12.1
   Compiling pyo3-ffi v0.20.3
   Compiling pyo3 v0.20.3
   Compiling pyo3-macros-backend v0.20.3
   Compiling pyo3-macros v0.20.3
   Compiling rpds-py v0.18.1 (/build/rpds_py-0.18.1)
    Finished `release` profile [optimized] target(s) in 20.62s
📖 Found type stub file at rpds.pyi
📦 Built wheel for CPython 3.12 to /build/rpds_py-0.18.1/dist/rpds_py-0.18.1-cp312-cp312-linux_x86_64.whl
Finished maturinBuildHook
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rpds_py-0.18.1-cp312-cp312-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed rpds_py-0.18.1-cp312-cp312-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/ccvif9x7fv0lnk7wzrfhcy878yh010ph-python3.11-rpds-py-0.18.1
shrinking /nix/store/ccvif9x7fv0lnk7wzrfhcy878yh010ph-python3.11-rpds-py-0.18.1/lib/python3.11/site-packages/rpds/rpds.cpython-312-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/ccvif9x7fv0lnk7wzrfhcy878yh010ph-python3.11-rpds-py-0.18.1...
patching script interpreter paths in /nix/store/ccvif9x7fv0lnk7wzrfhcy878yh010ph-python3.11-rpds-py-0.18.1
stripping (with command strip and flags -S -p) in  /nix/store/ccvif9x7fv0lnk7wzrfhcy878yh010ph-python3.11-rpds-py-0.18.1/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/hwdmp2f1vdp2x3pn5af39im3rpzp2d4l-python3.11-rpds-py-0.18.1-dist
checking for references to /build/ in /nix/store/hwdmp2f1vdp2x3pn5af39im3rpzp2d4l-python3.11-rpds-py-0.18.1-dist...
patching script interpreter paths in /nix/store/hwdmp2f1vdp2x3pn5af39im3rpzp2d4l-python3.11-rpds-py-0.18.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: rpds
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/nmqxyr00in2arwrq5qd1qipsanz1yrn5-python3-3.11.10/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/ccvif9x7fv0lnk7wzrfhcy878yh010ph-python3.11-rpds-py-0.18.1/lib/python3.11/site-packages/rpds/__init__.py", line 1, in <module>
    from .rpds import *
ModuleNotFoundError: No module named 'rpds.rpds'
```
I've already opened https://github.com/NixOS/nixpkgs/pull/365540 for maturin fixes.
