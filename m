From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.xone: 0.3-unstable-2024-03-16 -> 0.3-unstable-2024-04-25
Date: Tue, 03 Dec 2024 15:28:05 +0000
Message-ID: <361474.patch.fff7e44ed174@nixpkgs.nixlore.dev>
In-Reply-To: <361474@nixpkgs.nixlore.dev>
References: <361474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361474/commits/fff7e44ed17470e469c75d56aa35c5f889d22595
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xone/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index f75b4696f40b..d6d7665ec6cb 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -1,14 +1,20 @@
-{ stdenv, lib, fetchFromGitHub, kernel, fetchpatch }:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+  fetchpatch,
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
-  version = "0.3-unstable-2024-03-16";
+  version = "0.3-unstable-2024-04-25";
 
   src = fetchFromGitHub {
     owner = "medusalix";
     repo = "xone";
-    rev = "948d2302acdd6333295eaba4da06d96677290ad3";
-    hash = "sha256-srAEw1ai5KT0rmVUL3Dut9R2mNb00AAZVCcINikh2sM=";
+    rev = "29ec3577e52a50f876440c81267f609575c5161e";
+    hash = "sha256-ZKIV8KtrFEyabQYzWpxz2BvOAXKV36ufTI87VpIfkFs=";
   };
 
   patches = [
@@ -41,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     "VERSION=${finalAttrs.version}"
   ];
 
+  enableParallelBuilding = true;
   buildFlags = [ "modules" ];
   installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
   installTargets = [ "modules_install" ];
@@ -51,6 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ rhysmdnz ];
     platforms = platforms.linux;
+    broken = kernel.kernelOlder "5.11";
   };
-}
-)
+})
