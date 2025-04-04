From: "cryslith" <cryslith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zynaddsubfx
Date: Fri, 04 Apr 2025 23:00:47 +0000
Message-ID: <396144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396144
X-GitHub-Login: cryslith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build `pkgs.zynaddsubfx`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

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

       … while evaluating derivation 'zynaddsubfx-3.0.6'
         whose name attribute is located at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'zynaddsubfx-3.0.6'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:490:13:
          489|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          490|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          491|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while calling anonymous lambda
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:391:19:
          390|             ))
          391|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                   ^
          392|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:391:24:
          390|             ))
          391|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                        ^
          392|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … while calling 'getOutput'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/attrsets.nix:1745:13:
         1744|   getOutput =
         1745|     output: pkg:
             |             ^
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;

       … while evaluating a branch condition
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/attrsets.nix:1746:5:
         1745|     output: pkg:
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |     ^
         1747|

       … in the left operand of the OR (||) operator
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/attrsets.nix:1746:31:
         1745|     output: pkg:
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |                               ^
         1747|

       … in the argument of the not operator
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/attrsets.nix:1746:9:
         1745|     output: pkg:
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |         ^
         1747|

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:391:31:
          390|             ))
          391|             (map (drv: getDev drv.__spliced.buildHost or drv) (
             |                               ^
          392|               checkDependencyList "nativeBuildInputs" nativeBuildInputs'

       … while calling anonymous lambda
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/lists.nix:345:29:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          346|

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/lists.nix:345:32:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          346|

       … while calling anonymous lambda
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:348:18:
          347|         imap1 (
          348|           index: dep:
             |                  ^
          349|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then

       … while evaluating a branch condition
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:349:11:
          348|           index: dep:
          349|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |           ^
          350|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:349:71:
          348|           index: dep:
          349|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                                                       ^
          350|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:349:46:
          348|           index: dep:
          349|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                              ^
          350|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/stdenv/generic/make-derivation.nix:349:26:
          348|           index: dep:
          349|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                          ^
          350|             dep

       … while calling the 'elemAt' builtin
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/lists.nix:345:43:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          346|

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/all-packages.nix:9202:13:
         9201|
         9202|   cxxtest = python3Packages.callPackage ../development/libraries/cxxtest { };
             |             ^
         9203|

       … while calling 'callPackageWith'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/customisation.nix:240:19:
          239|   callPackageWith =
          240|     autoArgs: fn: args:
             |                   ^
          241|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/trivial.nix:989:5:
          988|     # TODO: Should we add call-time "type" checking like built in?
          989|     __functor = self: f;
             |     ^
          990|     __functionArgs = args;

       … while calling anonymous lambda
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/customisation.nix:161:7:
          160|     mirrorArgs (
          161|       origArgs:
             |       ^
          162|       let

       … while evaluating a branch condition
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       … while calling the 'isAttrs' builtin
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/customisation.nix:173:10:
          172|       in
          173|       if isAttrs result then
             |          ^
          174|         result

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       … while calling anonymous lambda
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/development/libraries/cxxtest/default.nix:1:1:
            1| {
             | ^
            2|   lib,

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/development/libraries/cxxtest/default.nix:7:1:
            6|
            7| python3Packages.buildPythonApplication rec {
             | ^
            8|   pname = "cxxtest";

       … while calling anonymous lambda
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:28:10:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |          ^
           29|     ) aliases;

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:28:17:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                 ^
           29|     ) aliases;

       … while calling 'removeDistribute'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:17:22:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                      ^
           18|

       … while evaluating a branch condition
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:17:29:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                             ^
           18|

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:17:32:
           16|   # sets from building on Hydra.
           17|   removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
             |                                ^
           18|

       … while calling 'isDerivation'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/lib/attrsets.nix:1251:18:
         1250|   */
         1251|   isDerivation = value: value.type or null == "derivation";
             |                  ^
         1252|

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:28:35:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                   ^
           29|     ) aliases;

       … while calling 'removeRecurseForDerivations'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:9:5:
            8|   removeRecurseForDerivations =
            9|     alias:
             |     ^
           10|     if alias.recurseForDerivations or false then

       … while evaluating a branch condition
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:10:5:
            9|     alias:
           10|     if alias.recurseForDerivations or false then
             |     ^
           11|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … from call site
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:28:64:
           27|     lib.mapAttrs (
           28|       n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
             |                                                                ^
           29|     ) aliases;

       … while calling 'checkInPkgs'
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:22:8:
           21|   checkInPkgs =
           22|     n: alias:
             |        ^
           23|     if builtins.hasAttr n super then throw "Alias ${n} is still in python-packages.nix" else alias;

       … while calling the 'throw' builtin
         at /nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source/pkgs/top-level/python-aliases.nix:40:21:
           39|   python27Packages = throw "do not use python27Packages when building Python packages, specify each used package as a separate argument"; # do not remove
           40|   python3Packages = throw "do not use python3Packages when building Python packages, specify each used package as a separate argument"; # do not remove
             |                     ^
           41|   python39Packages = throw "do not use python39Packages when building Python packages, specify each used package as a separate argument"; # do not remove

       error: do not use python3Packages when building Python packages, specify each used package as a separate argument
```
### Additional context

Similar to #395654

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`

### Notify maintainers

@kira-bruneau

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
GitHub: https://github.com/NixOS/nixpkgs/issues/396144
