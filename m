From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.nptyping
Date: Tue, 21 Jan 2025 21:05:17 +0000
Message-ID: <375638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375638
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build nixpkgs#python312Packages.nptyping`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/285990384

### Relevant log output
```console
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nptyping
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/fvvlvarknrdv72pg7f767ni0g8dc73nm-python3.12-nptyping-2.5.0/lib/python3.12/site-packages/nptyping/__init__.py", line 32, in <module>
    from nptyping.ndarray import NDArray
  File "/nix/store/fvvlvarknrdv72pg7f767ni0g8dc73nm-python3.12-nptyping-2.5.0/lib/python3.12/site-packages/nptyping/ndarray.py", line 40, in <module>
    from nptyping.shape import Shape
  File "/nix/store/fvvlvarknrdv72pg7f767ni0g8dc73nm-python3.12-nptyping-2.5.0/lib/python3.12/site-packages/nptyping/shape.py", line 29, in <module>
    from nptyping.shape_expression import (
  File "/nix/store/fvvlvarknrdv72pg7f767ni0g8dc73nm-python3.12-nptyping-2.5.0/lib/python3.12/site-packages/nptyping/shape_expression.py", line 36, in>
    from nptyping.typing_ import ShapeExpression, ShapeTuple
  File "/nix/store/fvvlvarknrdv72pg7f767ni0g8dc73nm-python3.12-nptyping-2.5.0/lib/python3.12/site-packages/nptyping/typing_.py", line 51, in <module>
    Bool8 = np.bool8
            ^^^^^^^^
  File "/nix/store/jajcj17x1mj1gsy1lhb7paf702z3kcx1-python3.12-numpy-2.2.0/lib/python3.12/site-packages/numpy/__init__.py", line 414, in __getattr__
    raise AttributeError("module {!r} has no attribute "
AttributeError: module 'numpy' has no attribute 'bool8'. Did you mean: 'bool'?
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375638
