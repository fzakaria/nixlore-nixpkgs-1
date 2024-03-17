From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: remove -shared suffix only from existing files
Date: Sun, 17 Mar 2024 20:02:01 +0000
Message-ID: <296741.patch.937f490e74b0@nixpkgs.nixlore.dev>
In-Reply-To: <296741@nixpkgs.nixlore.dev>
References: <296741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296741/commits/937f490e74b010d45d0c3700477cec059c3286f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index de0bc8bc3a2c..c6855a47f8e6 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -98,22 +98,11 @@ stdenv.mkDerivation rec {
   # The shared build creates binaries with -shared suffixes,
   # so we remove these suffixes.
   ''
-    mv ''${!outputBin}/bin/h5clear{-shared,}
-    mv ''${!outputBin}/bin/h5copy{-shared,}
-    mv ''${!outputBin}/bin/h5debug{-shared,}
-    mv ''${!outputBin}/bin/h5delete{-shared,}
-    mv ''${!outputBin}/bin/h5diff{-shared,}
-    mv ''${!outputBin}/bin/h5dump{-shared,}
-    mv ''${!outputBin}/bin/h5format_convert{-shared,}
-    mv ''${!outputBin}/bin/h5import{-shared,}
-    mv ''${!outputBin}/bin/h5jam{-shared,}
-    mv ''${!outputBin}/bin/h5ls{-shared,}
-    mv ''${!outputBin}/bin/h5mkgrp{-shared,}
-    mv ''${!outputBin}/bin/h5repack{-shared,}
-    mv ''${!outputBin}/bin/h5repart{-shared,}
-    mv ''${!outputBin}/bin/h5stat{-shared,}
-    mv ''${!outputBin}/bin/h5unjam{-shared,}
-    mv ''${!outputBin}/bin/h5watch{-shared,}
+    pushd ''${!outputBin}/bin
+    for file in *-shared; do
+      mv "$file" "''${file%%-shared}"
+    done
+    popd
   '';
 
   enableParallelBuilding = true;
