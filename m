From: "saviola777" <saviola777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ical2orgpy
Date: Sat, 28 Jun 2025 18:17:02 +0000
Message-ID: <420809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420809
X-GitHub-Login: saviola777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- build ical2orgpy

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/pkgs/stdenv/generic/make-derivation.nix:523:13:
          522|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          523|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          524|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'ical2orgpy-0.5'
         whose name attribute is located at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'ical2orgpy-0.5'
         at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/pkgs/stdenv/generic/make-derivation.nix:530:13:
          529|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          530|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          531|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … in the condition of the assert statement
         at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … in the right operand of the IMPL (->) operator
         at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/pkgs/development/interpreters/python/mk-python-derivation.nix:462:11:
          461|           drv.disabled
          462|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |           ^
          463|         ) { } drv

       … while calling the 'throw' builtin
         at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/pkgs/development/interpreters/python/mk-python-derivation.nix:462:14:
          461|           drv.disabled
          462|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |              ^
          463|         ) { } drv

       error: future-1.0.0 not supported for interpreter python3.13
```
### Additional context

Simplest solution would probably be to use python 3.12 (or 3.11, the most recent one officially supported according to the project repo), or remove the `future` dependency as I've tried to do [here](https://github.com/saviola777/ical2org.py/commit/684f50799f96943f8c4e043f0f1a5abc26fca481) since it doesn't seem to be used.
I selected "Hydra doesn't try to build the package" because the package doesn't seem to have been built with Python 3.13 by Hydra yet.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250624.30a61f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@StillerHarpo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420809
