From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: move src
Date: Mon, 31 Mar 2025 02:58:40 +0000
Message-ID: <394778.patch.978445ff15a8@nixpkgs.nixlore.dev>
In-Reply-To: <394778@nixpkgs.nixlore.dev>
References: <394778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394778/commits/978445ff15a87b1c90f6d19454c4a7d8e81244b2
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/common/libunwind/default.nix         | 50 +++++++++----------
 1 file changed, 24 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 5676af817ec2..2ac5a9ef3198 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -16,31 +16,6 @@
   getVersionFile,
 }:
 let
-  src' =
-    if monorepoSrc != null then
-      runCommand "libunwind-src-${version}" { inherit (monorepoSrc) passthru; } (
-        ''
-          mkdir -p "$out"
-        ''
-        + lib.optionalString (lib.versionAtLeast release_version "14") ''
-          cp -r ${monorepoSrc}/cmake "$out"
-        ''
-        + ''
-          cp -r ${monorepoSrc}/libunwind "$out"
-          mkdir -p "$out/libcxx"
-          cp -r ${monorepoSrc}/libcxx/cmake "$out/libcxx"
-          cp -r ${monorepoSrc}/libcxx/utils "$out/libcxx"
-          mkdir -p "$out/llvm"
-          cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
-        ''
-        + lib.optionalString (lib.versionAtLeast release_version "15") ''
-          cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
-          cp -r ${monorepoSrc}/runtimes "$out"
-        ''
-      )
-    else
-      src;
-
   patches = lib.optional (lib.versionOlder release_version "17") (
     getVersionFile "libunwind/gnu-install-dirs.patch"
   );
@@ -79,7 +54,30 @@ stdenv.mkDerivation (
 
     inherit version patches;
 
-    src = src';
+    src =
+      if monorepoSrc != null then
+        runCommand "libunwind-src-${version}" { inherit (monorepoSrc) passthru; } (
+          ''
+            mkdir -p "$out"
+          ''
+          + lib.optionalString (lib.versionAtLeast release_version "14") ''
+            cp -r ${monorepoSrc}/cmake "$out"
+          ''
+          + ''
+            cp -r ${monorepoSrc}/libunwind "$out"
+            mkdir -p "$out/libcxx"
+            cp -r ${monorepoSrc}/libcxx/cmake "$out/libcxx"
+            cp -r ${monorepoSrc}/libcxx/utils "$out/libcxx"
+            mkdir -p "$out/llvm"
+            cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
+          ''
+          + lib.optionalString (lib.versionAtLeast release_version "15") ''
+            cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
+            cp -r ${monorepoSrc}/runtimes "$out"
+          ''
+        )
+      else
+        src;
 
     sourceRoot =
       if lib.versionAtLeast release_version "15" then
