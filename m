From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.33.0 -> 1.34.2
Date: Fri, 12 Jan 2024 16:45:10 +0000
Message-ID: <280506.c1889629402@nixpkgs.nixlore.dev>
In-Reply-To: <280506@nixpkgs.nixlore.dev>
References: <280506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280506#issuecomment-1889629402
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm struggling to reproduce this error building locally with `nix-build` as it compiles just fine with a working binary, but `nixpkgs-review` is returning the following error while building `pure-protobuf`:
```python
Traceback (most recent call last):
  File "/nix/store/9c3airl0wm4q5pm70r8b2nv137aykvy7-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_impl.py>
    raise BackendUnavailable(data.get('traceback', ''))
pyproject_hooks._impl.BackendUnavailable: Traceback (most recent call last):
  File "/nix/store/9c3airl0wm4q5pm70r8b2nv137aykvy7-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_proc>
    obj = import_module(mod_path)
          ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/asiphbpiy2gmidfm3xbwcikayhs66289-python3-3.11.7/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'poetry_dynamic_versioning'

ERROR Backend 'poetry_dynamic_versioning.backend' is not available.
error: builder for '/nix/store/q2z4ac1g9w37rfsd4wflj58rxmlpklrz-python3.11-pure-protobuf-3.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'poetry_dynamic_versioning'
       >
       > ERROR Backend 'poetry_dynamic_versioning.backend' is not available.
       For full logs, run 'nix log /nix/store/q2z4ac1g9w37rfsd4wflj58rxmlpklrz-python3.11-pure-protobuf-3.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/0qm561rnvz3dcj1wdnkb1isrnfknihvh-komikku-1.34.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s0x6j0hlzgzb31my42kf2595pr0862hk-review-shell.drv' failed to build
```
