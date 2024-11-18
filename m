From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] skawarePackages.cleanPackaging.checkForRemainingFiles: remove `file`
Date: Mon, 18 Nov 2024 14:51:20 +0000
Message-ID: <356979.patch.46f72985ad40@nixpkgs.nixlore.dev>
In-Reply-To: <356979@nixpkgs.nixlore.dev>
References: <356979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356979/commits/46f72985ad40988cc7235e0d954861c4286d7924
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drops another six packages from the `execline` build closure,
which seems worth it considering its use as the default emulator
for non‐cross builds and the fact that this is only a convenience
for packagers, who will have to manually investigate the remaining
files anyway.
---
 pkgs/development/skaware-packages/clean-packaging.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/skaware-packages/clean-packaging.nix b/pkgs/development/skaware-packages/clean-packaging.nix
index d51cbec8aeb2..fe6d15c4089a 100644
--- a/pkgs/development/skaware-packages/clean-packaging.nix
+++ b/pkgs/development/skaware-packages/clean-packaging.nix
@@ -3,7 +3,7 @@
 # files were either discarded or moved to outputs.
 # This ensures nothing is forgotten and new files
 # are correctly handled on update.
-{ lib, stdenv, file, writeScript }:
+{ lib, stdenv, writeScript }:
 
 let
   globWith = lib.concatMapStringsSep "\n";
@@ -35,15 +35,15 @@ let
 
   # Shell script to check whether the build directory is empty.
   # If there are still files remaining, exit 1 with a helpful
-  # listing of all remaining files and their types.
+  # listing of all remaining files.
   checkForRemainingFiles = writeScript "check-for-remaining-files.sh" ''
     #!${stdenv.shell}
     echo "Checking for remaining source files"
-    rem=$(find -mindepth 1 -xtype f -print0 \
+    rem=$(find -mindepth 1 -xtype f -print \
            | tee $TMP/remaining-files)
     if [[ "$rem" != "" ]]; then
       echo "ERROR: These files should be either moved or deleted:"
-      cat $TMP/remaining-files | xargs -0 ${file}/bin/file
+      cat $TMP/remaining-files
       exit 1
     fi
   '';
