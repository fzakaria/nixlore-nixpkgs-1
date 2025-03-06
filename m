From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: avoid the need for applyPatches
Date: Thu, 06 Mar 2025 15:01:55 +0000
Message-ID: <387616.patch.7d9159cf9d5a@nixpkgs.nixlore.dev>
In-Reply-To: <387616@nixpkgs.nixlore.dev>
References: <387616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387616/commits/7d9159cf9d5a0f6103e13e765e834cdb6ea4c93a
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can simply pass finalAttrs.patches to fetchCargoVendor instead.
---
 pkgs/by-name/fi/fish/package.nix | 34 ++++++++++++--------------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 4665e80cf4b9..27c3c137859f 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   coreutils,
   darwin,
   glibcLocales,
@@ -28,9 +29,6 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
 
-  fetchpatch2,
-  applyPatches,
-
   # used to generate autocompletions from manpages and for configuration editing in the browser
   usePython ? true,
 
@@ -157,23 +155,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fish";
   version = "4.0.0";
 
-  src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "fish-shell";
-      repo = "fish-shell";
-      tag = finalAttrs.version;
-      hash = "sha256-BLbL5Tj3FQQCOeX5TWXMaxCpvdzZtKe5dDQi66uU/BM=";
-    };
-    patches = [
-      # Fix for wrong version number in Cargo.toml
-      # We need to apply this here instead of in the patch phase since we need
-      # the patched lock file for the cargo deps fetching
-      (fetchpatch2 {
-        name = "cargo_version.diff";
-        url = "https://github.com/fish-shell/fish-shell/commit/1e069b0fff20b153bc7f824f9f9b820ca4117e1e.diff?full_index=1";
-        hash = "sha256-XFJ0fT2Zanvdqt/iwgyH2IA/kIOcOHMNdsmuzjTX5qs=";
-      })
-    ];
+  src = fetchFromGitHub {
+    owner = "fish-shell";
+    repo = "fish-shell";
+    tag = finalAttrs.version;
+    hash = "sha256-BLbL5Tj3FQQCOeX5TWXMaxCpvdzZtKe5dDQi66uU/BM=";
   };
 
   env = {
@@ -183,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
+    inherit (finalAttrs) src patches;
     hash = "sha256-4ol4LvabhtjiMMWwV1wrcywFePOmU0Jub1sy+Ay7mLA=";
   };
 
@@ -204,6 +190,12 @@ stdenv.mkDerivation (finalAttrs: {
     # * <https://github.com/fish-shell/fish-shell/issues/7142>
     ./nix-darwin-path.patch
 
+    (fetchpatch2 {
+      name = "cargo_version.diff";
+      url = "https://github.com/fish-shell/fish-shell/commit/1e069b0fff20b153bc7f824f9f9b820ca4117e1e.diff?full_index=1";
+      hash = "sha256-XFJ0fT2Zanvdqt/iwgyH2IA/kIOcOHMNdsmuzjTX5qs=";
+    })
+
     # Fixes a build issue in kitty, see https://github.com/fish-shell/fish-shell/commit/97f0809b62a1fa77df1b9fcbbfe623b6187b5013
     # The first patch is needed since it introduces the BufferedOutputter type that's
     # used by the second one.
