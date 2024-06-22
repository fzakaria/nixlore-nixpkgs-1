From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra: 11.0.3 -> 11.1.1
Date: Sat, 22 Jun 2024 05:32:44 +0000
Message-ID: <321670.patch.adaf51e750c2@nixpkgs.nixlore.dev>
In-Reply-To: <321670@nixpkgs.nixlore.dev>
References: <321670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321670/commits/adaf51e750c202827c627ce7117ce8a657371757
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 7715b7f367b8..2a3bb65f8a79 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -11,16 +11,17 @@
   makeDesktopItem,
   copyDesktopItems,
   desktopToDarwinBundle,
-  icoutils,
   xcbuild,
   protobuf,
   ghidra-extensions,
+  python3,
+  python3Packages,
 }:
 
 let
   pkg_path = "$out/lib/ghidra";
   pname = "ghidra";
-  version = "11.0.3";
+  version = "11.1.1";
 
   releaseName = "NIX";
   distroPrefix = "ghidra_${version}_${releaseName}";
@@ -28,7 +29,7 @@ let
     owner = "NationalSecurityAgency";
     repo = "Ghidra";
     rev = "Ghidra_${version}_build";
-    hash = "sha256-IiLxaJvfJcK275FDZEsUCGp7haJjp8O2fUIoM4F9H30=";
+    hash = "sha256-t96FcAK3JwO66dOf4OhpOfU8CQfAczfF61Cg7m+B3fA=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -136,7 +137,7 @@ let
     '';
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-nKfJiGoZlDEpbCmYVKNZXz2PYIosCd4nPFdy3MfprHc=";
+    outputHash = "sha256-66gL4UFlBUo2JIEOXoF6tFvXtBdEX4b2MeSrV1b6Vg4=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -148,6 +149,12 @@ stdenv.mkDerivation (finalAttrs: {
     postPatch
     ;
 
+  # Don't create .orig files if the patch isn't an exact match.
+  patchFlags = [
+    "--no-backup-if-mismatch"
+    "-p1"
+  ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "ghidra";
@@ -167,6 +174,8 @@ stdenv.mkDerivation (finalAttrs: {
       makeBinaryWrapper
       copyDesktopItems
       protobuf
+      python3
+      python3Packages.pip
     ]
     ++ lib.optionals stdenv.isDarwin [
       xcbuild
