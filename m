From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: move patches
Date: Mon, 31 Mar 2025 02:58:41 +0000
Message-ID: <394778.patch.b51920cadbe7@nixpkgs.nixlore.dev>
In-Reply-To: <394778@nixpkgs.nixlore.dev>
References: <394778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394778/commits/b51920cadbe7d7de9a11d21573d6d871a92740f8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/common/libunwind/default.nix         | 45 ++++++++++---------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 2ac5a9ef3198..a414113fca53 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -16,27 +16,6 @@
   getVersionFile,
 }:
 let
-  patches = lib.optional (lib.versionOlder release_version "17") (
-    getVersionFile "libunwind/gnu-install-dirs.patch"
-  );
-
-  hasPatches = builtins.length patches > 0;
-
-  prePatch =
-    lib.optionalString
-      (lib.versionAtLeast release_version "15" && (hasPatches || lib.versionOlder release_version "18"))
-      ''
-        cd ../libunwind
-        chmod -R u+w .
-      '';
-
-  postPatch =
-    lib.optionalString
-      (lib.versionAtLeast release_version "15" && (hasPatches || lib.versionOlder release_version "18"))
-      ''
-        cd ../runtimes
-      '';
-
   postInstall =
     lib.optionalString (enableShared && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isWindows)
       ''
@@ -49,10 +28,32 @@ let
 in
 stdenv.mkDerivation (
   finalAttrs:
+  let
+    hasPatches = builtins.length finalAttrs.patches > 0;
+
+    prePatch =
+      lib.optionalString
+        (lib.versionAtLeast release_version "15" && (hasPatches || lib.versionOlder release_version "18"))
+        ''
+          cd ../libunwind
+          chmod -R u+w .
+        '';
+
+    postPatch =
+      lib.optionalString
+        (lib.versionAtLeast release_version "15" && (hasPatches || lib.versionOlder release_version "18"))
+        ''
+          cd ../runtimes
+        '';
+  in
   {
     pname = "libunwind";
 
-    inherit version patches;
+    inherit version;
+
+    patches = lib.optional (lib.versionOlder release_version "17") (
+      getVersionFile "libunwind/gnu-install-dirs.patch"
+    );
 
     src =
       if monorepoSrc != null then
