From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] pkgs/top-level/all-packages.nix: add ccCross & ccCrossChooser
Date: Fri, 23 May 2025 06:52:58 +0000
Message-ID: <410056.patch.016bb55b4bf6@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/016bb55b4bf69ee37f5272180870d35f4b1c8588
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix   |  8 +-------
 pkgs/top-level/all-packages.nix | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 69ea14be5c83..cb9d9e7f9b3b 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -118,14 +118,8 @@ lib.init bootStages
                 throw "no C compiler provided for this platform"
               else if crossSystem.isDarwin then
                 buildPackages.llvmPackages.libcxxClang
-              else if crossSystem.useLLVM or false then
-                buildPackages.llvmPackages.clang
-              else if crossSystem.useZig or false then
-                buildPackages.zig.cc
-              else if crossSystem.useArocc or false then
-                buildPackages.arocc
               else
-                buildPackages.gcc;
+                buildPackages.ccCross;
 
           };
         in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 863a571655fe..8a55e8f024c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8269,6 +8269,38 @@ with pkgs;
           "libgcc"
       );
 
+  # We can choose:
+  ccCrossChooser =
+    name:
+    if name == null then
+      null
+    else if name == "gcc" then
+      gcc
+    else if name == "clang" then
+      llvmPackages.clang
+    else if name == "arocc" then
+      arocc
+    else if name == "zig" then
+      zig.cc
+    else
+      throw "Unknown CC ${name}";
+
+  ccCross =
+    if stdenv.targetPlatform == stdenv.buildPlatform then
+      null
+    else
+      # TODO: use cc when https://github.com/NixOS/nixpkgs/pull/365057 is merged
+      ccCrossChooser (
+        if stdenv.targetPlatform.useLLVM or stdenv.targetPlatform.isDarwin then
+          "clang"
+        else if stdenv.targetPlatform.useArocc or false then
+          "arocc"
+        else if stdenv.targetPlatform.useZig or false then
+          "zig"
+        else
+          "gcc"
+      );
+
   # We can choose:
   libcCrossChooser =
     name:
