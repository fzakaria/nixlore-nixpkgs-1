From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsync: 0.6.2-unstable-2017-04-25 -> 0.6.3-unstable-2025-05-29
Date: Sun, 15 Jun 2025 03:50:48 +0000
Message-ID: <416862.patch.dc13b4e3a9cc@nixpkgs.nixlore.dev>
In-Reply-To: <416862@nixpkgs.nixlore.dev>
References: <416862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416862/commits/dc13b4e3a9cc624ef6c0e9c35e008456a3e72936
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cph6/zsync/compare/6cfe374f8f2310cbd624664ca98e5bb28244ba7a...a5cb28f923dd3cfdeb65e2930dd1faa727c2abf8
(cherry picked from commit 4089c35147f1a37edd5c06d695717decc337d0e3)
---
 pkgs/by-name/zs/zsync/package.nix                   | 11 ++++-------
 .../zs/zsync/read-blocksums-declaration-fix.patch   | 13 -------------
 2 files changed, 4 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/zs/zsync/read-blocksums-declaration-fix.patch

diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
index 934bf7e97a95..338a86a7bbaf 100644
--- a/pkgs/by-name/zs/zsync/package.nix
+++ b/pkgs/by-name/zs/zsync/package.nix
@@ -7,21 +7,18 @@
 
 stdenv.mkDerivation rec {
   pname = "zsync";
-  version = "0.6.2-unstable-2017-04-25";
+  version = "0.6.3-unstable-2025-05-29";
 
   src = fetchFromGitHub {
     owner = "cph6";
     repo = "zsync";
-    rev = "6cfe374f8f2310cbd624664ca98e5bb28244ba7a";
-    hash = "sha256-SnCzNDMyhMx+2JmgsrjtYDa31Ki1EWix9iBfaduDnro=";
+    rev = "a5cb28f923dd3cfdeb65e2930dd1faa727c2abf8";
+    hash = "sha256-gJs1P83AKWGipspeoFCSibZH+X6mmj3aL4+yjGO2YJo=";
   };
 
   sourceRoot = "${src.name}/c";
 
-  patches = [
-    ./remove-inexisting-rsumtest.patch
-    ./read-blocksums-declaration-fix.patch
-  ];
+  patches = [ ./remove-inexisting-rsumtest.patch ];
 
   makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
 
diff --git a/pkgs/by-name/zs/zsync/read-blocksums-declaration-fix.patch b/pkgs/by-name/zs/zsync/read-blocksums-declaration-fix.patch
deleted file mode 100644
index d4e8e638af49..000000000000
--- a/pkgs/by-name/zs/zsync/read-blocksums-declaration-fix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libzsync/zsync.c b/libzsync/zsync.c
-index 793a426..783c349 100644
---- a/libzsync/zsync.c
-+++ b/libzsync/zsync.c
-@@ -116,7 +116,7 @@ struct zsync_state {
- };
- 
- static int zsync_read_blocksums(struct zsync_state *zs, FILE * f,
--                                int rsum_bytes, int checksum_bytes,
-+                                int rsum_bytes, unsigned int checksum_bytes,
-                                 int seq_matches);
- static int zsync_sha1(struct zsync_state *zs, int fh);
- static int zsync_recompress(struct zsync_state *zs);
