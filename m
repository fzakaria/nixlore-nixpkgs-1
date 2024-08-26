From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importCargoLock: add support for patches
Date: Mon, 26 Aug 2024 19:39:29 +0000
Message-ID: <337538.patch.0afcab8eef47@nixpkgs.nixlore.dev>
In-Reply-To: <337538@nixpkgs.nixlore.dev>
References: <337538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337538/commits/0afcab8eef478206bb8957e5883629c8d7b02ff4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation https://www.github.com/nix-community/nixpkgs-wayland/issues/461#issuecomment-2294113236

This fixes the lockfile mismatch which happens when `cargoPatches` is used with
`cargoLock` because those patches are added to `patches`.
---
 pkgs/build-support/rust/import-cargo-lock.nix | 34 ++++++++++++++++---
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 3db3f0e5e1f0..871e15f9dbc2 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -1,4 +1,4 @@
-{ fetchgit, fetchurl, lib, writers, python3Packages, runCommand, cargo, jq }:
+{ fetchgit, fetchurl, lib, writers, python3Packages, runCommand, applyPatches, writeTextFile, cargo, jq }:
 
 {
   # Cargo lock file
@@ -7,6 +7,9 @@
   # Cargo lock file contents as string
 , lockFileContents ? null
 
+  # Applying patches requires IFD thus cannot be used in nixpkgs.
+, patches ? null
+
   # Allow `builtins.fetchGit` to be used to not require hashes for git dependencies
 , allowBuiltinFetchGit ? false
 
@@ -41,12 +44,33 @@ let
         sha = builtins.elemAt parts 4;
       } // lib.optionalAttrs (type != null) { inherit type value; };
 
-  # shadows args.lockFileContents
-  lockFileContents =
-    if lockFile != null
-    then builtins.readFile lockFile
+  lockFileContents' =
+    if (args.lockFile or null) != null
+    then builtins.readFile args.lockFile
     else args.lockFileContents;
 
+  lockFile' = (
+    applyPatches {
+      name = "cargo-lockFileContents-patched";
+      inherit patches;
+      unpackPhase = "cp $src ./Cargo.lock && chmod +w Cargo.lock";
+      installPhase = "cp ./Cargo.lock $out";
+      src =
+        if (args.lockFile or null) != null then
+          args.lockFile
+        else
+          writeTextFile {
+            name = "cargo-lockFileContents";
+            text = lockFileContents';
+          };
+    }
+  );
+
+  # shadows args.lockFile
+  lockFile = if patches != null then lockFile' else (args.lockFile or null);
+  # shadows args.lockFileContents
+  lockFileContents = if patches != null then builtins.readFile lockFile else lockFileContents';
+
   parsedLockFile = builtins.fromTOML lockFileContents;
 
   packages = parsedLockFile.package;
