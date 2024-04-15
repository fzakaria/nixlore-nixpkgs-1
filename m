From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nix: Add tests.compareEval
Date: Mon, 15 Apr 2024 17:48:40 +0000
Message-ID: <304332.patch.901214fb1890@nixpkgs.nixlore.dev>
In-Reply-To: <304332@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332/commits/901214fb18900ad8090e9e0657303645d3e75422
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to Adam Joseph for figuring out all-attrs-eval-under-tryEval,
which was a great starting point for producing a list of Nixpkgs
attributes.
---
 pkgs/test/eval/all-attributes-eval-shard.nix  |  56 +++++++++
 pkgs/test/eval/all-attributes.nix             | 111 ++++++++++++++++++
 pkgs/tools/package-management/nix/common.nix  |   2 +
 .../nix/tests/compareEval.nix                 |  38 ++++++
 4 files changed, 207 insertions(+)
 create mode 100644 pkgs/test/eval/all-attributes-eval-shard.nix
 create mode 100644 pkgs/test/eval/all-attributes.nix
 create mode 100644 pkgs/tools/package-management/nix/tests/compareEval.nix

diff --git a/pkgs/test/eval/all-attributes-eval-shard.nix b/pkgs/test/eval/all-attributes-eval-shard.nix
new file mode 100644
index 000000000000..4aff71e5b745
--- /dev/null
+++ b/pkgs/test/eval/all-attributes-eval-shard.nix
@@ -0,0 +1,56 @@
+# Runs in sandbox for all-attributes.nix's derivations.
+# Evaluate an interval of Nixpkgs attribute paths, returning the out paths
+{ attrPaths, path, shardCount, shardIndex }:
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
+  lib = pkgs.lib;
+
+  inherit (lib) sublist splitString;
+
+  numAttrs = builtins.length attrPaths;
+
+  firstAttr = (numAttrs * shardIndex) / shardCount;
+
+  lastAttr = (numAttrs * (shardIndex + 1)) / shardCount;
+
+  shardAttrPaths = sublist firstAttr (lastAttr - firstAttr) attrPaths;
+
+  result =
+    lib.genAttrs
+      # What we're returning as attributes represent paths into pkgs.
+      shardAttrPaths
+      tryEvalAttrPath;
+
+  tryEvalAttrPath = attrPath:
+    let
+      attempt = builtins.tryEval value;
+      attrPathElements = splitString "." attrPath;
+      rawValue = lib.attrByPath attrPathElements { error = "MISSING"; } pkgs;
+      value =
+        if lib.head attrPathElements == "vmTools"
+        then { error = "EXCLUDED"; }
+        else if ! lib.isDerivation rawValue
+        then { error = "NOT A DERIVATION"; }
+        else if rawValue.meta.available or true == false
+        then { error = "NOT AVAILABLE"; }
+        else
+          # This could be extended, but make sure to avoid infinite structures
+          # and use deepSeq so that the whole structure is covered by tryEval.
+          rawValue.outPath;
+    in
+      if attempt.success
+      then attempt.value
+      else { error = "EXCEPTION"; };
+in
+  result
diff --git a/pkgs/test/eval/all-attributes.nix b/pkgs/test/eval/all-attributes.nix
new file mode 100644
index 000000000000..e816c3618e9a
--- /dev/null
+++ b/pkgs/test/eval/all-attributes.nix
@@ -0,0 +1,111 @@
+# This is an entrypoint, invoked by the NixOS/nix CI and pkgs.nix.tests
+let
+  defaultPath =
+    if builtins.pathExists ../../../.git
+    then
+      # worktree
+      builtins.fetchGit ../../..
+      # or a fixed version, to cache evals when hacking
+      # builtins.fetchGit {
+      #   url = ../../..;
+      #   rev = "f70a4f73be98c64f4ea930f61bcc80df0f7487d7";
+      # }
+    else ../../..;
+in
+{ pkgs-path ? defaultPath
+, pkgs ? import pkgs-path {}
+, lib ? pkgs.lib
+, nix ? pkgs.nix
+  # shardCount = max-jobs may be most time efficient, but consumes a lot of memory.
+  # Using more shards reduces memory usage because of reachable objects that go unused.
+  # Using more shards tends to increase the time spent re-evaluating shared values.
+  # Anecdata:
+  # on a 12-core, max-jobs = 12, mem = 64G machine,
+  # 50 shards adds a 10% time overhead compared to 12
+  # Est. peak memory at 12 shards: 20 GB
+  #                     50 shards: 13 GB
+  # These memory measurements were quick and dirty by looking at memory usage
+  # graphs on a desktop system, which are noisy, especially because some swap was used.
+, shardCount ? 50
+, mask ? {}
+}:
+
+let
+  label = "by-${nix.pname}-${nix.version}";
+
+  attrPaths = import ./all-attrpaths.nix { inherit pkgs-path pkgs lib nix; writePaths = true; };
+
+  # This evaluates all the attribute paths in the Nixpkgs tree, and returns
+  # information about them.
+  combinedShards = pkgs.runCommand "all-attribute-values-${label}.json" {
+    shards = map (shard: shard + "/attrs.json") allShards;
+    nativeBuildInputs = [ pkgs.jq ];
+    knownIssues = builtins.toJSON mask;
+  } ''
+    jq -s 'reduce .[] as $item ({}; . * $item)
+      + $knownIssues' \
+      --argjson knownIssues "$knownIssues" \
+      $shards >$out
+  '';
+
+  allShards = lib.genList shard shardCount;
+
+  shard = shardIndex:
+    pkgs.runCommand "attr-values-shard-${shardIndexToString shardIndex}-of-${toString shardCount}-${label}" {
+    nativeBuildInputs = [
+      nix
+      pkgs.gitMinimal
+      pkgs.jq
+    ] ++ lib.optional pkgs.stdenv.isLinux pkgs.inotify-tools;
+    strictDeps = true;
+  }
+  ''
+    datadir="${nix}/share"
+    export TEST_ROOT=$(pwd)/test-tmp
+    export HOME=$(mktemp -d)
+    export NIX_BUILD_HOOK=
+    export NIX_CONF_DIR=$TEST_ROOT/etc
+    export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
+    export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
+    export NIX_STATE_DIR=$TEST_ROOT/var/nix
+    export NIX_STORE_DIR=/nix/store
+    export PAGER=cat
+    cacheDir=$TEST_ROOT/binary-cache
+
+    nix-store --init
+
+    # cp -r ${pkgs-path}/lib lib
+    # cp -r ${pkgs-path}/pkgs pkgs
+    # cp -r ${pkgs-path}/default.nix default.nix
+    # cp -r ${pkgs-path}/nixos nixos
+    # cp -r ${pkgs-path}/maintainers maintainers
+    # cp -r ${pkgs-path}/.version .version
+    # cp -r ${pkgs-path}/doc doc
+    mkdir $out
+    nix-instantiate --eval --strict --json ${./all-attributes-eval-shard.nix} \
+        --arg shardIndex ${toString shardIndex} \
+        --arg shardCount ${toString shardCount} \
+        --arg attrPaths 'builtins.fromJSON (builtins.readFile ${attrPaths}/paths.json)' \
+        --arg path ${pkgs-path} \
+        > $out/attrs.json
+  '';
+
+  # Padding is worth the effort because Nix usually schedules in order of name,
+  # giving a nice indication of progress.
+
+  toStringPad = size: int:
+    let
+      s = toString int;
+      padding = size - (lib.stringLength s);
+    in
+      if padding > 0
+      then lib.strings.replicate padding "0" + s
+      else s;
+
+  shardCountPad = lib.stringLength (toString shardCount);
+
+  # Note that progress counting starts at 1, not 0. E.g. number 50 out of 50.
+  shardIndexToString = shardIndex: toStringPad shardCountPad (shardIndex + 1);
+
+in
+  combinedShards
diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 69e5db4b0aeb..99baf4299c1d 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -81,6 +81,7 @@ in
 
   # passthru tests
 , pkgsi686Linux
+
 }: let
 self = stdenv.mkDerivation {
   pname = "nix";
@@ -250,6 +251,7 @@ self = stdenv.mkDerivation {
 
     tests = {
       nixi686 = pkgsi686Linux.nixVersions.${"nix_${lib.versions.major version}_${lib.versions.minor version}"};
+      compareEval = callPackage ./tests/compareEval.nix { nix = self; };
     };
   };
 
diff --git a/pkgs/tools/package-management/nix/tests/compareEval.nix b/pkgs/tools/package-management/nix/tests/compareEval.nix
new file mode 100644
index 000000000000..f75afa8031d7
--- /dev/null
+++ b/pkgs/tools/package-management/nix/tests/compareEval.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  nix,
+  nixVersions,
+  pkgs,
+  testers,
+}:
+
+let
+  knownIssues = {
+    "tests.pkgs-lib" = "KNOWN-UNREPRODUCIBLE";
+    "nixos-install-tools" = "KNOWN-UNREPRODUCIBLE";
+    "tests.nixos-functions.nixos-test" = "KNOWN-UNREPRODUCIBLE";
+  };
+
+  evalAllAttributes = nix: mask: import ../../../../test/eval/all-attributes.nix { inherit pkgs nix mask; };
+
+  referenceNix = nixVersions.nix_2_13;
+
+  otherNix =
+    if nix.version != referenceNix.version
+    then referenceNix
+    else nixVersions.stable;
+
+  testEvalAllAttributes =
+    let
+      hasKnownIssues = ! lib.versionAtLeast nix.version referenceNix.version; # Not sure which version; could be older
+      mask = lib.optionalAttrs hasKnownIssues knownIssues;
+    in
+      # TODO: Perform the comparison in jq, so that we get the diff in structured form,
+      #       and then if both are paths, re-eval and call nix-diff on it.
+      testers.testEqualContents {
+        assertion = "The attributes should match.";
+        expected = evalAllAttributes otherNix mask;
+        actual = evalAllAttributes nix mask;
+      };
+in
+  testEvalAllAttributes
