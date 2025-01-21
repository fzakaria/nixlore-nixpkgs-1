From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pkgsBolt: init
Date: Tue, 21 Jan 2025 06:09:03 +0000
Message-ID: <375435.patch.c6b39ff9e21e@nixpkgs.nixlore.dev>
In-Reply-To: <375435@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435/commits/c6b39ff9e21eb6edf43fc5f8fc254ccf5d47fd59
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/default.nix           | 17 ++++++++++++++++-
 pkgs/top-level/release-attrpaths-superset.nix   |  1 +
 pkgs/top-level/release.nix                      |  4 ++++
 pkgs/top-level/stage.nix                        | 14 ++++++++++++++
 4 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index d94d28c9b387..1b1713eb27e8 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -29,6 +29,7 @@
   monorepoSrc ? null,
   version ? null,
   patchesFn ? lib.id,
+  libxml2,
   # Allows passthrough to packages via newScope. This makes it possible to
   # do `(llvmPackages.override { <someLlvmDependency> = bar; }).clang` and get
   # an llvmPackages whose packages are overridden in an internally consistent way.
@@ -114,7 +115,21 @@ let
   tools = lib.makeExtensible (
     tools:
     let
-      callPackage = newScope (tools // args // metadata);
+      callPackage = newScope (
+        tools
+        // args
+        // metadata
+        // {
+          libxml2 =
+            if stdenv.targetPlatform.useBolt then
+              # Prevent infinite-recursion within "linuxHeaders".
+              libxml2.override {
+                pythonSupport = false;
+              }
+            else
+              libxml2;
+        }
+      );
       clangVersion =
         if (lib.versionOlder metadata.release_version "16") then
           metadata.release_version
diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 968ca142ecf7..b8d7730ea8c8 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -50,6 +50,7 @@ let
 
     # cross packagesets
     pkgsLLVM = true;
+    pkgsBolt = true;
     pkgsMusl = true;
     pkgsStatic = true;
     pkgsCross = true;
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 31fe8fb38e13..c2df7a519b1b 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -379,6 +379,10 @@ let
           "x86_64-linux"
           "aarch64-linux"
         ];
+        pkgsBolt.stdenv = [
+          "x86_64-linux"
+          "aarch64-linux"
+        ];
         pkgsArocc.stdenv = [
           "x86_64-linux"
           "aarch64-linux"
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 7bca60a4caa5..d0a00daf888d 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -237,6 +237,20 @@ let
       };
     };
 
+    pkgsBolt = nixpkgsFun {
+      overlays = [
+        (self': super': {
+          pkgsBolt = super';
+        })
+      ] ++ overlays;
+      # Bootstrap a cross stdenv and apply the Bolt post-link optimizer.
+      # This is currently not possible when compiling natively,
+      # so we don't need to check hostPlatform != buildPlatform.
+      crossSystem = stdenv.hostPlatform // {
+        useBolt = true;
+      };
+    };
+
     pkgsArocc = nixpkgsFun {
       overlays = [
         (self': super': {
