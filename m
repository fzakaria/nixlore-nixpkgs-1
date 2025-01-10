From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenvAdapters withCFlags broken in 24.11 on Linux
Date: Fri, 10 Jan 2025 15:12:38 +0000
Message-ID: <372679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372679
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The overlay `final: prev: { stdenv = prev.withCFlags [ ] prev.stdenv }` fails when building many packages (e.g.: `llvm`, `ffmpeg`, `srt`, `librist`) on `24.11` but succeeds on `24.05`.

This is for linux systems only, darwin is not affected.

Some packages, e.g. `hello` are not affected. I'm *guessing* (but can't think of a way to prove) that the root cause is `llvm` and thus affects any packages with `llvm` in their closure.

## Steps To Reproduce

These fail:

- `nix-build -E 'with import (fetchTarball "https://github.com/nixos/nixpkgs/archive/nixos-24.11.tar.gz") { system = "aarch64-linux"; overlays = [(final: prev: { stdenv = prev.withCFlags [ ] prev.stdenv; })]; }; llvm'`
- `nix-build -E 'with import (fetchTarball "https://github.com/nixos/nixpkgs/archive/nixos-24.11.tar.gz") { system = "x86_64-linux"; overlays = [(final: prev: { stdenv = prev.withCFlags [ ] prev.stdenv; })]; }; llvm'`

These succeed:

- `nix-build -E 'with import (fetchTarball "https://github.com/nixos/nixpkgs/archive/nixos-24.05.tar.gz") { system = "aarch64-linux"; overlays = [(final: prev: { stdenv = prev.withCFlags [ ] prev.stdenv; })]; }; llvm'`
- `nix-build -E 'with import (fetchTarball "https://github.com/nixos/nixpkgs/archive/nixos-24.05.tar.gz") { system = "x86_64-linux"; overlays = [(final: prev: { stdenv = prev.withCFlags [ ] prev.stdenv; })]; }; llvm'`

## Expected behavior

Build succeeds.

## Screenshots

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'llvm-18.1.8'
         whose name attribute is located at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'llvm-18.1.8'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:380:7:

          379|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          380|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          381|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while evaluating derivation 'cmake-3.30.5'
         whose name attribute is located at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'cmake-3.30.5'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:383:7:

          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while evaluating derivation 'libarchive-3.7.7'
         whose name attribute is located at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'libarchive-3.7.7'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:383:7:

          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while evaluating derivation 'e2fsprogs-1.47.1'
         whose name attribute is located at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'e2fsprogs-1.47.1'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:383:7:

          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:312:13:

          311|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          312|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |             ^
          313|     ]

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:312:18:

          311|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          312|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |                  ^
          313|     ]

       … while calling 'getOutput'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/attrsets.nix:1796:23:

         1795|   */
         1796|   getOutput = output: pkg:
             |                       ^
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/lists.nix:334:29:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          335|

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/lists.nix:334:32:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          335|

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:281:15:

          280|     imap1
          281|       (index: dep:
             |               ^
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:282:12:

          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |            ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/attrsets.nix:1282:5:

         1281|   isDerivation =
         1282|     value: value.type or null == "derivation";
             |     ^
         1283|

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/os-specific/linux/fuse/default.nix:16:12:

           15|
           16|   fuse_3 = mkFuse {
             |            ^
           17|     version = "3.16.2";

       … while calling 'mkFuse'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/os-specific/linux/fuse/default.nix:5:5:

            4|   mkFuse =
            5|     args:
             |     ^
            6|     callPackage (import ./common.nix args) {

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/os-specific/linux/fuse/default.nix:6:5:

            5|     args:
            6|     callPackage (import ./common.nix args) {
             |     ^
            7|       inherit util-linux;

       … while calling 'callPackageWith'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/customisation.nix:212:35:

          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/trivial.nix:1000:7:

          999|     { # TODO: Should we add call-time "type" checking like built in?
         1000|       __functor = self: f;
             |       ^
         1001|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/customisation.nix:136:17:

          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/customisation.nix:138:16:

          137|     let
          138|       result = f origArgs;
             |                ^
          139|

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/os-specific/linux/fuse/common.nix:3:1:

            2|
            3| {
             | ^
            4|   lib,

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/os-specific/linux/fuse/common.nix:22:1:

           21| in
           22| stdenv.mkDerivation rec {
             | ^
           23|   pname = "fuse";

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/adapters.nix:23:83:

           22|   # Wrap the original `mkDerivation` providing extra args to it.
           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
             |                                                                                   ^
           24|     (mkDerivationSuper args).overrideAttrs f);

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/adapters.nix:24:6:

           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
           24|     (mkDerivationSuper args).overrideAttrs f);
             |      ^
           25|

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/adapters.nix:23:83:

           22|   # Wrap the original `mkDerivation` providing extra args to it.
           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
             |                                                                                   ^
           24|     (mkDerivationSuper args).overrideAttrs f);

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/adapters.nix:24:5:

           23|   extendMkDerivationArgs = old: f: withOldMkDerivation old (_: mkDerivationSuper: args:
           24|     (mkDerivationSuper args).overrideAttrs f);
             |     ^
           25|

       … while calling anonymous lambda

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:100:8:

           99|     mkDerivationSimple
          100|       (f0:
             |        ^
          101|         let

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:110:11:

          109|         in
          110|           makeDerivationExtensible (self: attrs // (if builtins.isFunction f0 || f0?__functor then f self attrs else f0)))
             |           ^
          111|       attrs;

       … while calling 'makeDerivationExtensible'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:77:30:

           76|   # Based off lib.makeExtensible, with modifications:
           77|   makeDerivationExtensible = rattrs:
             |                              ^
           78|     let

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:92:9:

           91|       finalPackage =
           92|         mkDerivationSimple overrideAttrs args;
             |         ^
           93|

       … while calling 'mkDerivationSimple'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:516:1:

          515| # * [package attributes]: https://nixos.org/manual/nix/stable/glossary#package-attribute-set
          516| {
             | ^
          517|

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:596:1:

          595|
          596| extendDerivation
             | ^
          597|   validity.handled

       … while calling 'extendDerivation'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/customisation.nix:339:43:

          338|   */
          339|   extendDerivation = condition: passthru: drv:
             |                                           ^
          340|     let

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:645:33:

          644|    passthru)
          645|   (derivation (derivationArg // optionalAttrs envIsExportable checkedEnv));
             |                                 ^
          646|

       … while calling 'optionalAttrs'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/attrsets.nix:1351:5:

         1350|     cond:
         1351|     as:
             |     ^
         1352|     if cond then as else {};

       … from call site

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/pkgs/stdenv/generic/make-derivation.nix:581:12:

          580|       "When using structured attributes, `env` must be an attribute set of environment variables.";
          581|     assert assertMsg (overlappingNames == [ ])
             |            ^
          582|       "The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:\n${errors}";

       … while calling 'assertMsg'

         at /nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source/lib/asserts.nix:39:21:

           38|   # TODO(Profpatsch): add tests that check stderr
           39|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                     ^
           40|

       error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
         - NIX_CFLAGS_COMPILE: in `env`: " "; in derivation arguments: "-DFUSERMOUNT_DIR=\"/run/wrappers/bin\""
```

## Additional context

Possibly related to:

- https://github.com/NixOS/nixpkgs/issues/306953
- https://github.com/NixOS/nixpkgs/issues/269539
- https://github.com/NixOS/nixpkgs/issues/342201

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/6kjf87vc2d0wa27c5xjzba4mcfhhgd6q-source`

## Notify maintainers

Adding @NixOS/llvm but not sure this is specifically an LLVM issue; any help is appreciated.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372679
