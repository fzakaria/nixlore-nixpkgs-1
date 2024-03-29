From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pythonImportsCheckHook: doesn't work with .pth files
Date: Fri, 29 Mar 2024 17:34:21 +0000
Message-ID: <289340.c2027529819@nixpkgs.nixlore.dev>
In-Reply-To: <289340@nixpkgs.nixlore.dev>
References: <289340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289340#issuecomment-2027529819
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering whether just walking through PYTHONPATH as we do with NIX_PYTHONPATH in sitecustomize.py could be good enough? It
* is easy to implement - but still needs a python rebuild to be used in hooks.
* does not pollute the path, as python de-duplicates the paths
* seems to solve the problem.

I reformated your reproducer, @SomeoneSerge and added an override for the customized sitecustomize.py in pkgs.python.
For shell usage it would be sufficient to just add it to the withPackages env and ignoreCollisions, but we want it to work inside buildPythonPackage.

pythonimportscheck-pth.nix
```nix
{  pkgs ? import <nixpkgs> {}
,  dontUsePythonImportsCheck ? false }:


let
  python = pkgs.python3.override {
    self = pkgs.python3.overrideAttrs (old: {
      postFixup = old.postFixup + ''
        cp ${./sitecustomize.py} $out/lib/python3.11/site-packages/sitecustomize.py
      '';
    });
  };
  expression =
    { buildPythonPackage, python }:
    buildPythonPackage {
      pname = "repro";
      version = "0.0.0";
      format = "other";
      dontUnpack = true;
      dontBuild = true;
      installPhase = ''
      mkdir -p $out/${python.sitePackages}/wrapping_module/my_module
      touch $out/${python.sitePackages}/wrapping_module/my_module/__init__.py
      echo "wrapping_module" > $out/${python.sitePackages}/extra_path.pth
    '';

      inherit dontUsePythonImportsCheck;
      pythonImportsCheck = [ "my_module" ];
    };
in
(python.withPackages (ps: [ (ps.callPackage expression { }) ]))

```
sitecustomize.py
```python
"""
This is a Nix-specific module for discovering modules built with Nix.

The module recursively adds paths that are on `NIX_PYTHONPATH` to `sys.path`. In
order to process possible `.pth` files `site.addsitedir` is used.

The paths listed in `PYTHONPATH` are added to `sys.path` afterwards, but they
will be added before the entries we add here and thus take precedence.

Note the `NIX_PYTHONPATH` environment variable is unset in order to prevent leakage.

Similarly, this module listens to the environment variable `NIX_PYTHONEXECUTABLE`
and sets `sys.executable` to its value.
"""
import site
import sys
import os
import functools
import itertools

known_paths = site._init_pathinfo()
paths = filter(None, itertools.chain(
    os.environ.get('PYTHONPATH', '').split(':'),
    os.environ.pop('NIX_PYTHONPATH', '').split(':')
))
for path in paths:
    site.addsitedir(path, known_paths)

# Check whether we are in a venv or virtualenv.
# For Python 3 we check whether our `base_prefix` is different from our current `prefix`.
# For Python 2 we check whether the non-standard `real_prefix` is set.
# https://stackoverflow.com/questions/1871549/determine-if-python-is-running-inside-virtualenv
in_venv = (sys.version_info.major == 3 and sys.prefix != sys.base_prefix) or (sys.version_info.major == 2 and hasattr(sys, "real_prefix"))

if not in_venv:
    executable = os.environ.pop('NIX_PYTHONEXECUTABLE', None)
    prefix = os.environ.pop('NIX_PYTHONPREFIX', None)

    if 'PYTHONEXECUTABLE' not in os.environ and executable is not None:
        sys.executable = executable
    if prefix is not None:
        # Sysconfig does not like it when sys.prefix is set to None
        sys.prefix = sys.exec_prefix = prefix
        site.PREFIXES.insert(0, prefix)
```
sitecustomize.diff
```
diff --git a/pkgs/development/interpreters/python/sitecustomize.py b/pkgs/development/interpreters/python/sitecustomize.py
index d79a4696d8ea..96f5a1538ebd 100644
--- a/pkgs/development/interpreters/python/sitecustomize.py
+++ b/pkgs/development/interpreters/python/sitecustomize.py
@@ -16,12 +16,17 @@ import site
 import sys
 import os
 import functools
+import itertools
 
-paths = os.environ.pop('NIX_PYTHONPATH', None)
-if paths:
-    functools.reduce(lambda k, p: site.addsitedir(p, k), paths.split(':'), site._init_pathinfo())
+known_paths = site._init_pathinfo()
+paths = filter(None, itertools.chain(
+    os.environ.get('PYTHONPATH', '').split(':'),
+    os.environ.pop('NIX_PYTHONPATH', '').split(':')
+))
+for path in paths:
+    site.addsitedir(path, known_paths)
 
-# Check whether we are in a venv or virtualenv. 
+# Check whether we are in a venv or virtualenv.
 # For Python 3 we check whether our `base_prefix` is different from our current `prefix`.
 # For Python 2 we check whether the non-standard `real_prefix` is set.
 # https://stackoverflow.com/questions/1871549/determine-if-python-is-running-inside-virtualenv
```
With those changes, it builds and runs. Commands tested:
```
nix build --verbose --no-link --print-out-paths -f python-pth.nix
nix shell --verbose -f python-pth.nix --command python -c "import my_module; print(my_module.__path__); import sys; print('\n'.join(sys.path))"
```
