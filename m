From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.drbd: 9.2.9 -> 9.2.12
Date: Fri, 29 Nov 2024 21:30:43 +0000
Message-ID: <360238.patch.9fd3fbebd30d@nixpkgs.nixlore.dev>
In-Reply-To: <360238@nixpkgs.nixlore.dev>
References: <360238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360238/commits/9fd3fbebd30dee00412d68a6abecf8284c203af5
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/drbd/driver.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index cba11ba5946d..ce944bce3e0a 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -1,12 +1,21 @@
-{ stdenv, lib, fetchurl, kernel, nixosTests, flex, coccinelle, python3 }:
+{
+  stdenv,
+  lib,
+  fetchurl,
+  kernel,
+  nixosTests,
+  flex,
+  coccinelle,
+  python3,
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
-  version = "9.2.9";
+  version = "9.2.12";
 
   src = fetchurl {
     url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-MLG0hGvAjjkNxhszbpnb8fkzWUQC1zPhkeOaU0V5x3g=";
+    hash = "sha256-amdcyPTynGTaaZh558Q3KnGuGyyLJKnsY+NBCO26Jq0=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -18,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  enableParallelBuilding = true;
+
   makeFlags = kernel.makeFlags ++ [
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     "KVER=${kernel.version}"
