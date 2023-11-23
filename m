From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] delete obsolete leftover shell script
Date: Thu, 23 Nov 2023 09:36:13 +0000
Message-ID: <269403.patch.857dbcda0229@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/857dbcda02293b0b4ee1b7e836708f14c3dcf3eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/nohydra/build-everything.nix  |  0
 pkgs/top-level/release-outpaths-parallel.nix |  2 +-
 pkgs/top-level/release-outpaths-parallel.sh  | 13 -------------
 3 files changed, 1 insertion(+), 14 deletions(-)
 delete mode 100644 pkgs/top-level/nohydra/build-everything.nix
 delete mode 100755 pkgs/top-level/release-outpaths-parallel.sh

diff --git a/pkgs/top-level/nohydra/build-everything.nix b/pkgs/top-level/nohydra/build-everything.nix
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/top-level/release-outpaths-parallel.nix b/pkgs/top-level/release-outpaths-parallel.nix
index 8c624cb864b1..2f28a157c2f6 100644
--- a/pkgs/top-level/release-outpaths-parallel.nix
+++ b/pkgs/top-level/release-outpaths-parallel.nix
@@ -12,7 +12,7 @@ the number of cores -- this helps in two ways:
    (on one core) by making the job size smaller.
 
 */
-# see release-outpaths-parallel.sh
+# see pkgs/top-level/nohydra
 { lib ? import ../../lib
 , checkMeta
 , includeBroken ? true
diff --git a/pkgs/top-level/release-outpaths-parallel.sh b/pkgs/top-level/release-outpaths-parallel.sh
deleted file mode 100755
index 16dff0e1439e..000000000000
--- a/pkgs/top-level/release-outpaths-parallel.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-#!/usr/bin/env bash
-
-set -x
-CHECK_META=$1
-
-nix-instantiate --eval --strict --json pkgs/top-level/release-attrpaths-superset.nix -A names > release-attrpaths-superset.out
-
-NUM_CHUNKS=$((4*$NIX_BUILD_CORES))
-
-parallel -j $NIX_BUILD_CORES \
-  nix-env -qaP --no-name --out-path -f pkgs/top-level/release-outpaths-parallel.nix --arg checkMeta "$1" --arg numChunks $NUM_CHUNKS --arg myChunk \
-  -- $(seq 0 $(($NUM_CHUNKS-1))) \
-| sort
