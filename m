From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Mon, 29 Jul 2024 00:09:30 +0000
Message-ID: <330747.c2254718655@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2254718655
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the tests does give some failures:
```
$ nix build --nix-path nixpkgs=/home/romeo/.cache/nixpkgs-review/rev-be3be1e7e35e4f7e9fad1201a02433eae885bc6d/nixpkgs nixpkgs-overlays=/tmp/tmp163ez3ls --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/romeo/.cache/nixpkgs-review/rev-be3be1e7e35e4f7e9fad1201a02433eae885bc6d/build.nix
error: builder for '/nix/store/z66aimfiwgxk69mhxf3qk7p0f6hhni8r-python3.11-clip-anytorch-2.6.0.drv' failed with exit code 1;
       last 25 log lines:
       > Finished executing pythonRemoveTestsDir
       > calling 'postFixup' function hook '_makeSymlinksRelativeInAllOutputs'
       > calling 'postFixup' function hook '_multioutPropagateDev'
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: clip
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/747rhv8hh2w8kqwyni7jcfqzxpldxxcv-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/sf0j9smjrvcyxnnip645grb26v0kcmc4-python3.11-clip-anytorch-2.6.0/lib/python3.11/site-packages/clip/__init__.py", line 1, in <module>
       >     from .clip import *
       >   File "/nix/store/sf0j9smjrvcyxnnip645grb26v0kcmc4-python3.11-clip-anytorch-2.6.0/lib/python3.11/site-packages/clip/clip.py", line 6, in <module>
       >     from pkg_resources import packaging
       > ImportError: cannot import name 'packaging' from 'pkg_resources' (/nix/store/jdjkcr1pvhlm11zmal2q4ik2f35rmrmm-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/pkg_resources/__init__.py)
       For full logs, run 'nix-store -l /nix/store/z66aimfiwgxk69mhxf3qk7p0f6hhni8r-python3.11-clip-anytorch-2.6.0.drv'.

```
I'm not really sure what's going on, however.
