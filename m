From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.pyscf
Date: Thu, 26 Oct 2023 09:17:30 +0000
Message-ID: <263544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263544
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nix-build -A python311Packages.pyscf`

### Build log
```
======================================================================
ERROR: test suite for <module 'test_molden' from '/build/source/pyscf/tools/test/test_molden.py'>
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/ms6bibg17ybs8gd7a9xmdbh38cm130kv-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/suite.py", line 209, in run
    self.setUp()
  File "/nix/store/ms6bibg17ybs8gd7a9xmdbh38cm130kv-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/suite.py", line 292, in setUp
    self.setupContext(ancestor)
  File "/nix/store/ms6bibg17ybs8gd7a9xmdbh38cm130kv-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/suite.py", line 315, in setupContext
    try_run(context, names)
  File "/nix/store/ms6bibg17ybs8gd7a9xmdbh38cm130kv-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/util.py", line 453, in try_run
    inspect.getargspec(func)
    ^^^^^^^^^^^^^^^^^^
AttributeError: module 'inspect' has no attribute 'getargspec'

----------------------------------------------------------------------
```
See https://hydra.nixos.org/build/238978230

### Additional context
Broke 3 days ago, [Hydra diff](https://hydra.nixos.org/api/scmdiff?rev2=8dfad603247387df1df4826b8bea58efc5d012d8&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=&type=git&rev1=2caca43de3d3e678a0d2873fa12abdb845eae585)

(also broken for python-3.10 and x86_64-darwin, probably here https://github.com/NixOS/nixpkgs/pull/262332)

### Notify maintainers

@sheepforce

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263544
