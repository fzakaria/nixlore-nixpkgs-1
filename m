From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.lld: move patches out of common
Date: Wed, 05 Mar 2025 05:13:54 +0000
Message-ID: <387179.patch.bedea3bd31d7@nixpkgs.nixlore.dev>
In-Reply-To: <387179@nixpkgs.nixlore.dev>
References: <387179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387179/commits/bedea3bd31d7e166a158643df8d2cd6934b90073
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix         | 17 --------------
 .../compilers/llvm/common/lld/default.nix     | 23 +++++++++++++++++--
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 06a38b45064e..6d2195c1628a 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -658,23 +658,6 @@ let
       };
 
       lld = callPackage ./lld {
-        patches =
-          [ (metadata.getVersionFile "lld/gnu-install-dirs.patch") ]
-          ++ lib.optional (lib.versions.major metadata.release_version == "14") (
-            metadata.getVersionFile "lld/fix-root-src-dir.patch"
-          )
-          ++ lib.optional (
-            lib.versionAtLeast metadata.release_version "16" && lib.versionOlder metadata.release_version "18"
-          ) (metadata.getVersionFile "lld/add-table-base.patch")
-          ++ lib.optional (lib.versions.major metadata.release_version == "18") (
-            # https://github.com/llvm/llvm-project/pull/97122
-            fetchpatch {
-              name = "more-openbsd-program-headers.patch";
-              url = "https://github.com/llvm/llvm-project/commit/d7fd8b19e560fbb613159625acd8046d0df75115.patch";
-              stripLen = 1;
-              hash = "sha256-7wTy7XDTx0+fhWQpW1KEuz7xJvpl42qMTUfd20KGOfA=";
-            }
-          );
       };
 
       lldbPlugins = lib.makeExtensible (
diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index 49371bb24883..7c8906e2439e 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , llvm_meta
 , release_version
-, patches ? []
 , buildLlvmTools
 , monorepoSrc ? null
 , src ? null
@@ -13,6 +12,8 @@
 , libllvm
 , version
 , devExtraCmakeFlags ? []
+, getVersionFile
+, fetchpatch
 }:
 let
   pname = "lld";
@@ -35,12 +36,30 @@ let
   '';
 in
 stdenv.mkDerivation (rec {
-  inherit pname version patches;
+  inherit pname version;
 
   src = src';
 
   sourceRoot = "${src.name}/${pname}";
 
+  patches =
+    [ (getVersionFile "lld/gnu-install-dirs.patch") ]
+    ++ lib.optional (lib.versions.major release_version == "14") (
+      getVersionFile "lld/fix-root-src-dir.patch"
+    )
+    ++ lib.optional (
+      lib.versionAtLeast release_version "16" && lib.versionOlder release_version "18"
+    ) (getVersionFile "lld/add-table-base.patch")
+    ++ lib.optional (lib.versions.major release_version == "18") (
+      # https://github.com/llvm/llvm-project/pull/97122
+      fetchpatch {
+        name = "more-openbsd-program-headers.patch";
+        url = "https://github.com/llvm/llvm-project/commit/d7fd8b19e560fbb613159625acd8046d0df75115.patch";
+        stripLen = 1;
+        hash = "sha256-7wTy7XDTx0+fhWQpW1KEuz7xJvpl42qMTUfd20KGOfA=";
+      }
+    );
+
   nativeBuildInputs = [ cmake ] ++ lib.optional (lib.versionAtLeast release_version "15") ninja;
   buildInputs = [ libllvm libxml2 ];
 
