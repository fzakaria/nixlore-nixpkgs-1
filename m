From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 23:25:19 +0000
Message-ID: <343376.c2365358656@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2365358656
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're mixing different Python versions. Override the Python version nbqa is using before applying `toPythonModule`.

If you mean doing
```nix
  myPython = pkgs.python311;

  myPythonEnv = myPython.withPackages (pyPkgs: [
    pyPkgs.isort
    pyPkgs.black
    # ... lots of other packages
    (pyPkgs.toPythonModule (pkgs.nbqa.override { python3 = myPython; }))
  ]);
```
then this doesn't work either. The build fails with
```
Executing pypaBuildPhase
Creating a wheel...
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/skbkbfq2bjqnfvwcw68cyrrhbisjgphp-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_impl.py", line 321, in _call_hook
    raise BackendUnavailable(data.get('traceback', ''))
pyproject_hooks._impl.BackendUnavailable: Traceback (most recent call last):
  File "/nix/store/skbkbfq2bjqnfvwcw68cyrrhbisjgphp-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 77, in _build_backend
    obj = import_module(mod_path)
          ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zy22nlap6gznpjhqry4w0hgw5mf62q3f-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'setuptools'

ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
```
I am not 100% sure, why does this happen, since it does specify `python3.pkgs.setuptools` as its `build-system`.

Also, the derivation uses `black` in its `nativeCheckInputs`, so I am guessing that I would also have to override black with `black = (pyPkgs.toPythonApplication pyPkgs.black);` ?

---

@dotlambda, can you, please, reconsider treating `nbqa` as a "pure" application? :pray:

As I mentioned previously, while `nbqa` might not be directly imported by other code, it does sometimes run arbitrary user-provided python code (and it does so using the python environment that `nbqa` was installed into), so I don't think it makes too much sense to treat it as a "standalone" application in that case.

The `nixpkgs` reference manual, when talking about `buildPythonApplication` also states

> Since the package is an application, a consumer doesn’t need to care about Python versions or modules, which is why they don’t go in python3Packages.

But in this case, the consumer of the application **might** care about Python versions and modules (when using `nbqa` with custom tools rather than the "built-in" tools). The way I see it, "library" and "application" aren't categories with hard boundaries. There is a significant amount of overlap between them.
