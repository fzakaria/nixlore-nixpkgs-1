From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Tue, 06 Feb 2024 18:45:09 +0000
Message-ID: <286763.rc1480392652@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1480178321@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1480178321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1480392652
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

I tried
```diff
diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
index 46f1e6de5684..ece0eae37842 100644
--- a/pkgs/development/python-modules/openai-triton/default.nix
+++ b/pkgs/development/python-modules/openai-triton/default.nix
@@ -10,6 +10,7 @@
 , cmake
 , ninja
 , pybind11
+, runCommand
 , gtest
 , zlib
 , ncurses
@@ -150,7 +151,15 @@ buildPythonPackage rec {
   # ];
 
   # Ultimately, torch is our test suite:
-  passthru.tests = { inherit torchWithRocm; };
+  passthru.tests = {
+    inherit torchWithRocm;
+    import-triton = runCommand "import-triton" { nativeBuildInputs = [(python.withPackages (ps: [ ps.openai-triton ]))]; } ''
+      python << \EOF
+      import triton
+      import triton.language
+      EOF
+    '';
+  };
 
   pythonRemoveDeps = [
     # Circular dependency, cf. https://github.com/openai/triton/issues/1374
```
...and it's actually much worse, it asks for setuptools at runtime:
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/2wysms24y327y5wd790r8q3fpgpspqr7-python3-3.11.7-env/lib/python3.11/site-packages/triton/__init__.py", line 8, in <module>
    from .runtime import (
  File "/nix/store/2wysms24y327y5wd790r8q3fpgpspqr7-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/__init__.py", line 1, in <module>
    from .autotuner import (Autotuner, Config, Heuristics, OutOfResources, autotune,
  File "/nix/store/2wysms24y327y5wd790r8q3fpgpspqr7-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/autotuner.py", line 8, in <module>
    from .jit import KernelInterface
  File "/nix/store/2wysms24y327y5wd790r8q3fpgpspqr7-python3-3.11.7-env/lib/python3.11/site-packages/triton/runtime/jit.py", line 14, in <module>
    from ..common.backend import get_backend, path_to_ptxas
  File "/nix/store/2wysms24y327y5wd790r8q3fpgpspqr7-python3-3.11.7-env/lib/python3.11/site-packages/triton/common/__init__.py", line 1, in <module>
    from .build import _build, cuda_include_dir, libcuda_dirs
  File "/nix/store/2wysms24y327y5wd790r8q3fpgpspqr7-python3-3.11.7-env/lib/python3.11/site-packages/triton/common/build.py", line 10, in <module>
    import setuptools
ModuleNotFoundError: No module named 'setuptools'
```
EDIT: upstream: https://github.com/openai/triton/blob/8f47bdcc9257db82c3040539f55186f126a64edf/python/triton/common/build.py#L94-L103
