From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "splice.nix: make `pkgs` `splicedPackages`"
Date: Fri, 06 Dec 2024 16:58:59 +0000
Message-ID: <362496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362496
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#349316

```
       … in the right operand of the update (//) operator
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:32:59:
           31|         # Other pkgs sets
           32|         pkgsBuildBuild // pkgsBuildTarget // pkgsHostHost // pkgsTargetTarget
             |                                                           ^
           33|         # The same pkgs sets one probably intends

       … in the left operand of the update (//) operator
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:34:9:
           33|         # The same pkgs sets one probably intends
           34|         // pkgsBuildHost // pkgsHostTarget;
             |         ^
           35|       merge = name: {

       … from call site
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:79:32:
           78|             pkgsHostTarget = getOutputs valueHostTarget;
           79|             pkgsTargetTarget = tryGetOutputs valueTargetTarget;
             |                                ^
           80|             # Just recur on plain attrsets

       … while calling 'tryGetOutputs'
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:62:29:
           61|             # on {}
           62|             tryGetOutputs = value0:
             |                             ^
           63|               let

       … from call site
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:66:15:
           65|               in
           66|               getOutputs (lib.optionalAttrs success value);
             |               ^
           67|             getOutputs = value: lib.genAttrs

       … while calling 'getOutputs'
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:67:26:
           66|               getOutputs (lib.optionalAttrs success value);
           67|             getOutputs = value: lib.genAttrs
             |                          ^
           68|               (value.outputs or (lib.optional (value ? out) "out"))

       … from call site
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:67:33:
           66|               getOutputs (lib.optionalAttrs success value);
           67|             getOutputs = value: lib.genAttrs
             |                                 ^
           68|               (value.outputs or (lib.optional (value ? out) "out"))

       … while calling 'genAttrs'
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/lib/attrsets.nix:1246:5:
         1245|     names:
         1246|     f:
             |     ^
         1247|     listToAttrs (map (n: nameValuePair n (f n)) names);

       … while calling the 'listToAttrs' builtin
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/lib/attrsets.nix:1247:5:
         1246|     f:
         1247|     listToAttrs (map (n: nameValuePair n (f n)) names);
             |     ^
         1248|

       … while calling the 'map' builtin
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/lib/attrsets.nix:1247:18:
         1246|     f:
         1247|     listToAttrs (map (n: nameValuePair n (f n)) names);
             |                  ^
         1248|

       … from call site
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:66:27:
           65|               in
           66|               getOutputs (lib.optionalAttrs success value);
             |                           ^
           67|             getOutputs = value: lib.genAttrs

       … while calling 'optionalAttrs'
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/lib/attrsets.nix:1351:5:
         1350|     cond:
         1351|     as:
             |     ^
         1352|     if cond then as else {};

       … while evaluating a branch condition
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/lib/attrsets.nix:1352:5:
         1351|     as:
         1352|     if cond then as else {};
             |     ^
         1353|

       … while calling the 'tryEval' builtin
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/splice.nix:64:26:
           63|               let
           64|                 inherit (builtins.tryEval value0) success value;
             |                          ^
           65|               in

       … while evaluating the attribute 'gcc13Stdenv'
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/all-packages.nix:6065:3:
         6064|   gcc12Stdenv = overrideCC gccStdenv buildPackages.gcc12;
         6065|   gcc13Stdenv = overrideCC gccStdenv buildPackages.gcc13;
             |   ^
         6066|   gcc14Stdenv = overrideCC gccStdenv buildPackages.gcc14;

       … from call site
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/all-packages.nix:6065:17:
         6064|   gcc12Stdenv = overrideCC gccStdenv buildPackages.gcc12;
         6065|   gcc13Stdenv = overrideCC gccStdenv buildPackages.gcc13;
             |                 ^
         6066|   gcc14Stdenv = overrideCC gccStdenv buildPackages.gcc14;

       … while calling 'overrideCC'
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/stdenv/adapters.nix:35:24:
           34|   # Override the compiler in stdenv for specific packages.
           35|   overrideCC = stdenv: cc: stdenv.override {
             |                        ^
           36|     allowedRequisites = null;

       … while evaluating a branch condition
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/all-packages.nix:6051:5:
         6050|   gccStdenv =
         6051|     if stdenv.cc.isGNU
             |     ^
         6052|     then stdenv

       … while evaluating the attribute 'cc.isGNU'
         at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/stdenv/generic/default.nix:168:15:
          167|
          168|       inherit cc hasCC;
             |               ^
          169|

       error: infinite recursion encountered
       at /nix/store/3h4h1w28dnzwn4x7ldj17kdnnkhh09m0-source/pkgs/top-level/all-packages.nix:6051:8:
         6050|   gccStdenv =
         6051|     if stdenv.cc.isGNU
             |        ^
         6052|     then stdenv
         ```
         
         https://github.com/NixOS/nixpkgs/actions/runs/12202727756/job/34044092263

---
GitHub: https://github.com/NixOS/nixpkgs/pull/362496
base-commit: 2463134e4cfcfcf08c2c5e77f15f6b3e4f28b9c9
