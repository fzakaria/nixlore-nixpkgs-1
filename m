From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] mvfst: propagate required dependencies
Date: Tue, 19 Nov 2024 15:14:07 +0000
Message-ID: <357299.patch.eab32259dcca@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/eab32259dcca241f699f0b5d765555acd9d7afc5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e5709fe8148e9af89d7eca372eda64d6fe7ab6a7)
---
 pkgs/by-name/mv/mvfst/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index 379f292bcfb6..73f06c4cd677 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -7,12 +7,13 @@
   cmake,
   ninja,
 
-  fizz,
   folly,
   gflags,
   glog,
   apple-sdk_11,
   darwinMinVersionHook,
+
+  fizz,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      fizz
       folly
       gflags
       glog
@@ -43,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
       (darwinMinVersionHook "11.0")
     ];
 
+  propagatedBuildInputs = [
+    fizz
+  ];
+
   cmakeFlags =
     [
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
