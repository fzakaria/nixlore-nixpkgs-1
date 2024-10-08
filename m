From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvpl: 2.10.1 -> 2.13.0
Date: Tue, 08 Oct 2024 19:07:14 +0000
Message-ID: <347328.patch.2e279ed7ee19@nixpkgs.nixlore.dev>
In-Reply-To: <347328@nixpkgs.nixlore.dev>
References: <347328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347328/commits/2e279ed7ee192ab89bc05b943e88a294fefd05e9
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/intel/libvpl/releases/tag/v2.10.2
https://github.com/intel/libvpl/releases/tag/v2.11.0
https://github.com/intel/libvpl/releases/tag/v2.12.0
https://github.com/intel/libvpl/releases/tag/v2.13.0
---
 pkgs/by-name/li/libvpl/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
index e4fb7e0180ab..c0ae60f2bb96 100644
--- a/pkgs/by-name/li/libvpl/package.nix
+++ b/pkgs/by-name/li/libvpl/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvpl";
-  version = "2.10.1";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "libvpl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2yfJo4iwI/h0CJ+mJJ3cAyG5S7KksUibwJHebF3MR+E=";
+    hash = "sha256-H+pRdpk1B/QgsXaTxhQfm3JW5Plgz4esrUV1kKfjY1s=";
   };
 
   nativeBuildInputs = [
@@ -24,13 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-      "-DENABLE_DRI3=ON"
-      "-DENABLE_DRM=ON"
-      "-DENABLE_VA=ON"
-      "-DENABLE_WAYLAND=ON"
-      "-DENABLE_X11=ON"
-      "-DINSTALL_EXAMPLE_CODE=OFF"
-      "-DBUILD_TOOLS=OFF"
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   patches = [
@@ -40,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  doCheck = true;
+
   meta = with lib; {
     description = "Intel Video Processing Library";
     homepage = "https://intel.github.io/libvpl/";
