From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freeimage
Date: Sun, 29 Jun 2025 12:46:49 +0000
Message-ID: <420975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420975
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Create a file named `freeimage.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "599c15307b9183452da3087c465de726ca969b47";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "16xqbpbp6snl22q5nxx4lhb4cn93kvd26c7fksy93pj23pd65f8x";
      };
      pkgs = import nixpkgsTarball {
        config.permittedInsecurePackages = [
          "freeimage-3.18.0-unstable-2024-04-18"
        ];
      };
    in
    pkgs.freeimage
    ```
1. Try to build that Nix expression by running this command:

    ```bash
    nix-build --show-trace <path to freeimage.nix>
    ```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ nix-build --show-trace freeimage.nix 
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'freeimage-3.18.0-unstable-2024-04-18'
         whose name attribute is located at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'buildInputs' of derivation 'freeimage-3.18.0-unstable-2024-04-18'
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:523:13:
          522|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          523|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          524|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling anonymous lambda
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:430:19:
          429|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          430|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                   ^
          431|           ]

       … from call site
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:430:24:
          429|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          430|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                        ^
          431|           ]

       … while calling 'getOutput'
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/lib/attrsets.nix:1745:13:
         1744|   getOutput =
         1745|     output: pkg:
             |             ^
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;

       … while evaluating a branch condition
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/lib/attrsets.nix:1746:5:
         1745|     output: pkg:
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |     ^
         1747|

       … in the left operand of the OR (||) operator
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/lib/attrsets.nix:1746:31:
         1745|     output: pkg:
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |                               ^
         1747|

       … in the argument of the not operator
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/lib/attrsets.nix:1746:9:
         1745|     output: pkg:
         1746|     if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
             |         ^
         1747|

       … from call site
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:430:31:
          429|             (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          430|             (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                               ^
          431|           ]

       … while calling anonymous lambda
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/lib/lists.nix:345:29:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          346|

       … from call site
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/lib/lists.nix:345:32:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          346|

       … while calling anonymous lambda
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:378:18:
          377|         imap1 (
          378|           index: dep:
             |                  ^
          379|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then

       … while evaluating a branch condition
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:379:11:
          378|           index: dep:
          379|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |           ^
          380|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:379:71:
          378|           index: dep:
          379|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                                                       ^
          380|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:379:46:
          378|           index: dep:
          379|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                                              ^
          380|             dep

       … in the left operand of the OR (||) operator
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/stdenv/generic/make-derivation.nix:379:26:
          378|           index: dep:
          379|           if dep == null || isDerivation dep || builtins.isString dep || builtins.isPath dep then
             |                          ^
          380|             dep

       … while calling the 'elemAt' builtin
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/lib/lists.nix:345:43:
          344|   */
          345|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          346|

       … while evaluating the attribute 'dev_private'
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/by-name/li/libjpeg_turbo/package.nix:92:5:
           91|     updateScript = nix-update-script { };
           92|     dev_private = throw "not supported anymore";
             |     ^
           93|     tests = {

       … while calling the 'throw' builtin
         at /nix/store/vp1sxscd7pqmndhx0g9zx3f79rriqir0-source/pkgs/by-name/li/libjpeg_turbo/package.nix:92:19:
           91|     updateScript = nix-update-script { };
           92|     dev_private = throw "not supported anymore";
             |                   ^
           93|     tests = {

       error: not supported anymore
$
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.804936.a676066377a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zlc6g9gnww4c7ab6pyl16abql29wi3df-nixos-25.05/nixos`

### Notify maintainers

@L-as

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420975
