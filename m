From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Wed, 12 Mar 2025 04:31:39 +0000
Message-ID: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using [pyliblo](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/pyliblo/default.nix#L39) with Python 3.13, a development shell build fails due to a Cython dependency for the liblo library.

### Steps to reproduce

Use the following `flake.nix` to create a nix development shell using `nix develop .#default`.
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
        customPython = pkgs.python313.withPackages (ps: with ps; [
          #cython # commenting out this line does not help either
          pkgs.liblo
          pyliblo
        ]);
      in {
        devShells = {
          default = pkgs.mkShell {
            buildInputs = [
              customPython
            ];
          };
        };
      });
}
```
### Expected behaviour

Python 3.13 should build with pyliblo with a current Cython version

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nix-shell'
         whose name attribute is located at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'buildInputs' of derivation 'nix-shell'
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/stdenv/generic/make-derivation.nix:422:7:
          421|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          422|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          423|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3-3.13.2-env'
         whose name attribute is located at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'passAsFile' of derivation 'python3-3.13.2-env'
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/trivial-builders/default.nix:64:9:
           63|         inherit buildCommand name;
           64|         passAsFile = [ "buildCommand" ]
             |         ^
           65|           ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the attribute 'passAsFile'
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while calling the 'map' builtin
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/build-support/buildenv/default.nix:67:21:
           66|   let
           67|     chosenOutputs = map (drv: {
             |                     ^
           68|       paths =

       … from call site
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/development/interpreters/python/wrapper.nix:20:13:
           19|   env = let
           20|     paths = requiredPythonModules (extraLibs ++ [ python ] ) ;
             |             ^
           21|     pythonPath = "${placeholder "out"}/${python.sitePackages}";

       … while calling 'requiredPythonModules'
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/development/interpreters/python/python-packages-base.nix:65:5:
           64|   requiredPythonModules =
           65|     drvs:
             |     ^
           66|     let

       … while calling the 'foldl'' builtin
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/development/interpreters/python/python-packages-base.nix:69:5:
           68|     in
           69|     lib.unique (
             |     ^
           70|       [ python ] ++ modules ++ lib.concatLists (lib.catAttrs "requiredPythonModules" modules)

       … while calling anonymous lambda
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/lib/lists.nix:1847:25:
         1846|   */
         1847|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
             |                         ^
         1848|

       … while evaluating a branch condition
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/lib/lists.nix:1847:28:
         1846|   */
         1847|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
             |                            ^
         1848|

       … while calling the 'elem' builtin
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/lib/lists.nix:1847:31:
         1846|   */
         1847|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
             |                               ^
         1848|

       … while evaluating the attribute 'outPath'
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/lib/customisation.nix:421:7:
          420|         drv.drvPath;
          421|       outPath =
             |       ^
          422|         assert condition;

       … while evaluating the attribute 'outPath'
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/lib/customisation.nix:421:7:
          420|         drv.drvPath;
          421|       outPath =
             |       ^
          422|         assert condition;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3.13-pyliblo-0.10.0'
         whose name attribute is located at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.13-pyliblo-0.10.0'
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/stdenv/generic/make-derivation.nix:419:7:
          418|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          419|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          420|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … in the condition of the assert statement
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … in the right operand of the IMPL (->) operator
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/development/interpreters/python/mk-python-derivation.nix:467:7:
          466|       drv.disabled
          467|       -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |       ^
          468|     ) { } (toPythonModule drv);

       … while calling the 'throw' builtin
         at /nix/store/pqgpwakx0m4r75zg34954w5mwi5shg89-source/pkgs/development/interpreters/python/mk-python-derivation.nix:467:10:
          466|       drv.disabled
          467|       -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |          ^
          468|     ) { } (toPythonModule drv);

       error: cython-0.29.37.1 not supported for interpreter python3.13
```
### Additional context

Based on the logs I believe this is a versioning problem as the current Cython version is 3.0.12, and nixos-unstable currently has 3.0.11. However, the log seems to use a different versioning system as it states 0.29.37.1 which is confusing, I'm not sure where that version number is from.

I've found a similar issue #332407, however, the author of these issue has a rather large nixos configuration that installs Python/Cython somewhere and is difficult to narrow down. Hopefully, this shell file can provide a better starting point for debugging.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250305.d69ab0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/b19xi89pgm1arig3l9xqn1h81zjd1j91-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389149
