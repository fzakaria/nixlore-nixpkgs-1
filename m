From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages_latest.v4l2loopback: nixfmt
Date: Wed, 22 Jan 2025 13:38:35 +0000
Message-ID: <375833.patch.c91bf08f5d70@nixpkgs.nixlore.dev>
In-Reply-To: <375833@nixpkgs.nixlore.dev>
References: <375833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375833/commits/c91bf08f5d700a065a4e129ef299be1630534b24
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/v4l2loopback/default.nix            | 28 ++++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index 86457e253770..9d38f55a7f58 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -1,8 +1,16 @@
-{ lib, stdenv, fetchFromGitHub, kernel, kmod }:
-
-let version = "0.13.2";
-
-in stdenv.mkDerivation {
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kmod,
+}:
+
+let
+  version = "0.13.2";
+
+in
+stdenv.mkDerivation {
   pname = "v4l2loopback";
   version = "${version}-${kernel.version}";
 
@@ -13,7 +21,10 @@ in stdenv.mkDerivation {
     hash = "sha256-rcwgOXnhRPTmNKUppupfe/2qNUBDUqVb3TeDbrP5pnU=";
   };
 
-  hardeningDisable = [ "format" "pic" ];
+  hardeningDisable = [
+    "format"
+    "pic"
+  ];
 
   preBuild = ''
     substituteInPlace Makefile --replace "modules_install" "INSTALL_MOD_PATH=$out modules_install"
@@ -26,7 +37,10 @@ in stdenv.mkDerivation {
     make install-utils PREFIX=$bin
   '';
 
-  outputs = [ "out" "bin" ];
+  outputs = [
+    "out"
+    "bin"
+  ];
 
   makeFlags = kernel.makeFlags ++ [
     "KERNELRELEASE=${kernel.modDirVersion}"
