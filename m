From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] matio: avoid ac_cv_av_copy check to fix cross building
Date: Sun, 08 Dec 2024 17:47:36 +0000
Message-ID: <363303.patch.7322145b0341@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/7322145b03415901e7bae78f770b141ec8c533b8
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set ac_cv_av_copy to indicate the av_copy function exists.
The function should exist in C99 implementations.

Add passthru tests and update script.
Remove use of pname.
Reduce scope of lib.
Add myself as maintainer.
---
 pkgs/by-name/ma/matio/package.nix | 35 ++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
index 7b4953064e8e..f763608c3cb5 100644
--- a/pkgs/by-name/ma/matio/package.nix
+++ b/pkgs/by-name/ma/matio/package.nix
@@ -1,7 +1,14 @@
 {
   fetchurl,
+  hdf5,
   lib,
+  matio,
+  nix-update-script,
+  pkgconf,
   stdenv,
+  testers,
+  validatePkgConfig,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,13 +20,39 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-naaYk0ohVprwWOY0hWRmb0UCnmwrCHjKDY+WCb93uNg=";
   };
 
+  configureFlags = [ "ac_cv_va_copy=1" ];
+
+  nativeBuildInputs = [
+    pkgconf
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    hdf5
+    zlib
+  ];
+
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = matio;
+        versionCheck = true;
+      };
+      version = testers.testVersion {
+        package = matio;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://sourceforge.net/p/matio/news/";
     description = "C library for reading and writing Matlab MAT files";
     homepage = "http://matio.sourceforge.net/";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ jwillikers ];
     mainProgram = "matdump";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "matio" ];
   };
 })
