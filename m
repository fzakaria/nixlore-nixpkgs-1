From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nix.tests.compareEval: Add diffing
Date: Mon, 15 Apr 2024 17:48:42 +0000
Message-ID: <304332.patch.25393e66ca15@nixpkgs.nixlore.dev>
In-Reply-To: <304332@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332/commits/25393e66ca15122e3a19cd7306658abae2fddac9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/eval/all-attributes-eval-shard.nix  |   5 +-
 pkgs/test/eval/all-attributes.nix             |   9 +-
 .../nix/tests/compareEval-reinstantiate.nix   |  88 +++++++++++++
 .../nix/tests/compareEval.nix                 | 120 ++++++++++++++++--
 4 files changed, 204 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/tools/package-management/nix/tests/compareEval-reinstantiate.nix

diff --git a/pkgs/test/eval/all-attributes-eval-shard.nix b/pkgs/test/eval/all-attributes-eval-shard.nix
index 4aff71e5b745..93bb44d1fa51 100644
--- a/pkgs/test/eval/all-attributes-eval-shard.nix
+++ b/pkgs/test/eval/all-attributes-eval-shard.nix
@@ -47,7 +47,10 @@ let
         else
           # This could be extended, but make sure to avoid infinite structures
           # and use deepSeq so that the whole structure is covered by tryEval.
-          rawValue.outPath;
+          rawValue.drvPath or
+            # TODO: A derivation path would be preferable for diffing
+            #       https://github.com/NixOS/nixpkgs/pull/281536
+            rawValue.outPath;
     in
       if attempt.success
       then attempt.value
diff --git a/pkgs/test/eval/all-attributes.nix b/pkgs/test/eval/all-attributes.nix
index e816c3618e9a..f949b70cd2d2 100644
--- a/pkgs/test/eval/all-attributes.nix
+++ b/pkgs/test/eval/all-attributes.nix
@@ -8,7 +8,7 @@ let
       # or a fixed version, to cache evals when hacking
       # builtins.fetchGit {
       #   url = ../../..;
-      #   rev = "f70a4f73be98c64f4ea930f61bcc80df0f7487d7";
+      #   rev = ".....";
       # }
     else ../../..;
 in
@@ -74,13 +74,6 @@ let
 
     nix-store --init
 
-    # cp -r ${pkgs-path}/lib lib
-    # cp -r ${pkgs-path}/pkgs pkgs
-    # cp -r ${pkgs-path}/default.nix default.nix
-    # cp -r ${pkgs-path}/nixos nixos
-    # cp -r ${pkgs-path}/maintainers maintainers
-    # cp -r ${pkgs-path}/.version .version
-    # cp -r ${pkgs-path}/doc doc
     mkdir $out
     nix-instantiate --eval --strict --json ${./all-attributes-eval-shard.nix} \
         --arg shardIndex ${toString shardIndex} \
diff --git a/pkgs/tools/package-management/nix/tests/compareEval-reinstantiate.nix b/pkgs/tools/package-management/nix/tests/compareEval-reinstantiate.nix
new file mode 100644
index 000000000000..15229f4b82d3
--- /dev/null
+++ b/pkgs/tools/package-management/nix/tests/compareEval-reinstantiate.nix
@@ -0,0 +1,88 @@
+{
+  expected,
+  actual,
+  path,
+}:
+
+let
+  pkgs = import path {
+    system = "x86_64-linux";
+
+    # Just evaluate as much as possible.
+    config = {
+      allowUnfree = true;
+      allowInsecure = true;
+      allowBroken = true;
+    };
+  };
+
+  inherit (pkgs) lib;
+
+  show = lib.generators.toPretty { multiline = false; };
+
+  allAttrPaths = expected // actual;
+
+  differences =
+    lib.concatMapAttrs
+      (attrPath: _v: lib.optionalAttrs (expected.${attrPath} or null != actual.${attrPath} or null) {
+        ${attrPath} = {
+          expected = expected.${attrPath} or "NOT RECURSED INTO";
+          actual = actual.${attrPath} or "NOT RECURSED INTO";
+        };
+      })
+      allAttrPaths;
+
+  report = lib.concatStringsSep "\n"
+    (lib.mapAttrsToList
+      (attrPath: { expected, actual }: ''
+        ${"    "}${attrPath}:
+                expected: ${show expected}
+                actual:   ${show actual}''
+      )
+      differences
+    );
+
+  commands =
+    lib.concatStringsSep
+      "\n"
+      (lib.mapAttrsToList
+        (attrPath: { expected, actual }:
+          if lib.strings.hasPrefix "/" expected && lib.strings.hasPrefix "/" actual
+          then
+          # We instantiate the derivations again. Storing them would be
+          # inefficient, because most of the time we don't need them, and many
+          # would be duplicated because of the sharding.
+          ''
+            expected=$($nix_expected/bin/nix-instantiate \
+              $path \
+              --attr '${attrPath}' \
+              --argstr system x86_64-linux \
+              --arg config '{ allowUnfree = true; allowInsecure = true; allowBroken = true; }')
+            actual=$($nix_actual/bin/nix-instantiate \
+              $path \
+              --attr '${attrPath}' \
+              --argstr system x86_64-linux \
+              --arg config '{ allowUnfree = true; allowInsecure = true; allowBroken = true; }')
+            nix-diff --color=always $actual $expected | tee $out/diffs/'${attrPath}.diff.color'
+            nix-diff $actual $expected > $out/diffs/'${attrPath}.diff'
+            touch $out/failed
+          ''
+          else ''
+            cat | tee $out/diffs/'${attrPath}' <<EOF
+            ${attrPath}:
+                expected: ${show expected}
+                actual: ${show actual}
+            EOF
+            touch $out/failed
+          ''
+        )
+        differences
+      );
+
+
+in
+{
+  inherit commands;
+  report = if report == "" then "OK" else report;
+}
+
diff --git a/pkgs/tools/package-management/nix/tests/compareEval.nix b/pkgs/tools/package-management/nix/tests/compareEval.nix
index f75afa8031d7..ff6c3f0ccbb3 100644
--- a/pkgs/tools/package-management/nix/tests/compareEval.nix
+++ b/pkgs/tools/package-management/nix/tests/compareEval.nix
@@ -1,38 +1,140 @@
 {
+  fetchFromGitHub,
+  jq,
   lib,
   nix,
   nixVersions,
+  nix-diff,
   pkgs,
-  testers,
+  pkgs-path ? builtins.fetchGit ../../../../..,
+  runCommand,
 }:
 
 let
   knownIssues = {
+    # pkgs-lib-formats-tests.drv has floats with different number of digits compared to Nix 2.3
     "tests.pkgs-lib" = "KNOWN-UNREPRODUCIBLE";
+    # options.json, used in the docs, also a float rendered to string
     "nixos-install-tools" = "KNOWN-UNREPRODUCIBLE";
+    # same options.json
     "tests.nixos-functions.nixos-test" = "KNOWN-UNREPRODUCIBLE";
   };
 
   evalAllAttributes = nix: mask: import ../../../../test/eval/all-attributes.nix { inherit pkgs nix mask; };
 
-  referenceNix = nixVersions.nix_2_13;
+  # This is the Nix package to all others are compared against.
+  #
+  # We didn't pick Nix 2.3 because it had different logic for printing floats,
+  # and it's the only currently packaged Nix that has the old behavior.
+  # By making 2.13 the reference version, we can check all attributes without
+  # making any exceptions (knownIssues above). Updates of 2.3 will be tested
+  # against 2.13, and vice versa.
+  # Thus equivalence to 2.3, the minimum version currently supported by Nixpkgs,
+  # is inferred by transitivity; not directly.
+  referenceNix = nixVersions.nix_2_13.overrideAttrs (o: {
+    # This runs in the sandbox, without network access, so we don't need to
+    # care about vulnerabilities. The host Nix is responsible for security;
+    # not this one.
+    meta = o.meta // { knownVulnerabilities = []; };
+  });
 
   otherNix =
     if nix.version != referenceNix.version
     then referenceNix
     else nixVersions.stable;
 
-  testEvalAllAttributes =
+  # TODO (nix-diff > 1.0.20): Remove this override
+  nix-diff_master = nix-diff.overrideAttrs (o: {
+    patches = [];
+    version = "1.0.21pre-f31e0c1";
+    src = fetchFromGitHub {
+      owner = "Gabriella439";
+      repo = "nix-diff";
+      rev = "f31e0c1b5cc21b21e266d823ddca4ab2bce15967";
+      hash = "sha256-36eiphOwAivbfCHKgfUTu7SKpeXii4/2DgAhAG1ifxQ=";
+    };
+    prePatch = "";
+  });
+
+  evalAndCompareAllAttributes =
     let
-      hasKnownIssues = ! lib.versionAtLeast nix.version referenceNix.version; # Not sure which version; could be older
+      hasKnownIssues = ! lib.versionAtLeast nix.version "2.13"; # Not sure which version; could be older than 2.13
       mask = lib.optionalAttrs hasKnownIssues knownIssues;
     in
-      # TODO: Perform the comparison in jq, so that we get the diff in structured form,
-      #       and then if both are paths, re-eval and call nix-diff on it.
-      testers.testEqualContents {
-        assertion = "The attributes should match.";
+      runCommand "compare-attributes-nix-${nix.version}-vs-${otherNix.version}" {
         expected = evalAllAttributes otherNix mask;
+        nix_expected = otherNix;
         actual = evalAllAttributes nix mask;
-      };
+        nix_actual = nix;
+        path = pkgs-path;
+        nativeBuildInputs = [
+          nix
+          pkgs.gitMinimal
+          jq
+          nix-diff_master
+        ];
+        strictDeps = true;
+      }
+      ''
+        export TEST_ROOT=$(pwd)/test-tmp
+        export HOME=$(mktemp -d)
+        export NIX_BUILD_HOOK=
+        export NIX_CONF_DIR=$TEST_ROOT/etc
+        export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
+        export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
+        export NIX_STATE_DIR=$TEST_ROOT/var/nix
+        export NIX_REMOTE=$TEST_ROOT/store
+        export NIX_STORE_DIR=/nix/store
+        export PAGER=cat
+        cacheDir=$TEST_ROOT/binary-cache
+
+        nix-store --init
+
+        mkdir -p $out/diffs
+        nix-instantiate --eval --strict --json ${./compareEval-reinstantiate.nix} \
+            --arg expected "builtins.fromJSON (builtins.readFile $expected)" \
+            --arg actual "builtins.fromJSON (builtins.readFile $actual)" \
+            --arg path $path \
+            --show-trace \
+            > $out/comparison.json
+        (
+          # echo script:
+          # jq -r .commands $out/comparison.json | cat -n
+          eval "set -euo pipefail; $(jq -r .commands $out/comparison.json)"
+        )
+        cp -r $NIX_REMOTE $out/store
+        (
+          # This configures your shell environment so that Nix uses the store
+          # containing the instantiated derivations.
+          echo "export NIX_STORE_DIR='$NIX_STORE_DIR'"
+          echo "export NIX_REMOTE='$out/store?read-only=true'"
+        ) >$out/env.sh
+
+        cat <<<"$out/store?read-only=true" >$out/store-uri
+      '';
+
+  testEvalAllAttributes =
+    runCommand "check-${evalAndCompareAllAttributes.name}" {
+      comparison = evalAndCompareAllAttributes;
+      nativeBuildInputs = [ jq ];
+    } ''
+      if [[ -e $comparison/failed ]]; then
+        echo "Found differences:"
+        jq -r .report $comparison/comparison.json
+        echo "Diffs are available in:"
+        echo "    ls $comparison/diffs"
+        echo "Store files can be manually inspected at:"
+        echo "    $comparison/store"
+        echo "Load store environment:"
+        echo "    source $comparison/env.sh"
+        echo "Use store URI:"
+        echo "    nix --store $(cat $comparison/store-uri) --extra-experimental-features read-only-local-store"
+        echo "nix-diff:"
+        echo "    NIX_REMOTE=$(sed -e 's/?.*//' < $comparison/store-uri) ${nix-diff_master}/bin/nix-diff"
+        exit 1;
+      else
+        mkdir $out
+      fi
+    '';
 in
   testEvalAllAttributes
