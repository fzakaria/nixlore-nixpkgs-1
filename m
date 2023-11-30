From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] pkgs/top-level/release-outpaths-parallel.{nix,sh}: init 5x faster eval checks
Date: Thu, 30 Nov 2023 04:14:00 +0000
Message-ID: <271101.patch.843819d811bb@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/843819d811bb28e7d1625d2c67fdd931b36d7705
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a 32-core machine, the following command takes 4m58s:

  NIX_BUILD_CORES=32 time pkgs/top-level/release-outpaths-parallel.sh false

Produces exactly the same output as this command, which takes 24m10s:

  time nix-env -qaP --no-name --out-path --arg checkMeta false -f pkgs/top-level/release-outpaths.nix | sort

... in 1/5th of the wall-clock time.  So the eval-check latency is
reduced by 5x.

Includes

- https://github.com/NixOS/nixpkgs/pull/269356

pkgs/top-level/release-outpaths-parallel.nix: pass includeBroken
---
 pkgs/top-level/release-outpaths-parallel.nix | 56 ++++++++++++++++++++
 pkgs/top-level/release-outpaths-parallel.sh  | 13 +++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/top-level/release-outpaths-parallel.nix
 create mode 100755 pkgs/top-level/release-outpaths-parallel.sh

diff --git a/pkgs/top-level/release-outpaths-parallel.nix b/pkgs/top-level/release-outpaths-parallel.nix
new file mode 100644
index 000000000000..db3aba6b549e
--- /dev/null
+++ b/pkgs/top-level/release-outpaths-parallel.nix
@@ -0,0 +1,56 @@
+/*
+Invocation:
+
+
+Invocation; note that the number of processes spawned is four times
+the number of cores -- this helps in two ways:
+
+1. Keeping cores busy while I/O operations are in flight
+
+2. Since the amount of time needed for the jobs is *not* balanced
+   this minimizes the "tail latency" for the very last job to finish
+   (on one core) by making the job size smaller.
+
+*/
+# see release-outpaths-parallel.sh
+{ lib ? import ../../lib
+, checkMeta
+, includeBroken ? true
+, path ? ./../..
+, myChunk
+, numChunks
+
+# This file should contain the result of:
+#   nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names
+, attrPathFile ? ../../release-attrpaths-superset.out
+}:
+
+let
+  attrPaths = builtins.fromJSON (builtins.readFile attrPathFile);
+  chunkSize = (lib.length attrPaths) / numChunks;
+  myPaths =
+    let
+      dropped = lib.drop (chunkSize*myChunk) attrPaths;
+    in
+      if myChunk == numChunks - 1
+      then dropped
+      else lib.take chunkSize dropped;
+
+  unfiltered = import ./release-outpaths.nix {
+    inherit checkMeta path includeBroken;
+  };
+
+  filtered = lib.pipe myPaths [
+    (map (lib.splitString "."))
+    (map (path: lib.setAttrByPath path (lib.attrByPath path null unfiltered)))
+    (builtins.foldl' lib.recursiveUpdate {})
+  ];
+
+  recurseEverywhere = val:
+    if lib.isDerivation val || !(lib.isAttrs val)
+    then val
+    else (builtins.mapAttrs (_: v: recurseEverywhere v) val)
+         // { recurseForDerivations = true; };
+
+in
+  recurseEverywhere filtered
diff --git a/pkgs/top-level/release-outpaths-parallel.sh b/pkgs/top-level/release-outpaths-parallel.sh
new file mode 100755
index 000000000000..16dff0e1439e
--- /dev/null
+++ b/pkgs/top-level/release-outpaths-parallel.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env bash
+
+set -x
+CHECK_META=$1
+
+nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names > release-attrpaths-superset.out
+
+NUM_CHUNKS=$((4*$NIX_BUILD_CORES))
+
+parallel -j $NIX_BUILD_CORES \
+  nix-env -qaP --no-name --out-path -f pkgs/top-level/release-outpaths-parallel.nix --arg checkMeta "$1" --arg numChunks $NUM_CHUNKS --arg myChunk \
+  -- $(seq 0 $(($NUM_CHUNKS-1))) \
+| sort
