From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] libcdio: add pkgConfigModules
Date: Tue, 25 Mar 2025 17:04:37 +0000
Message-ID: <393134.patch.79c1f678fd21@nixpkgs.nixlore.dev>
In-Reply-To: <393134@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134/commits/79c1f678fd21e7804215559f1b0f13f3abd5e4b2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdio/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 4524640721c3..4c89d3bc40c0 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  testers,
   texinfo,
   libcddb,
   pkg-config,
@@ -11,14 +12,14 @@
   libiconv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libcdio";
   version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "libcdio";
     repo = "libcdio";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-izjZk2kz9PkLm9+INUdl1e7jMz3nUsQKdplKI9Io+CM=";
   };
 
@@ -31,8 +32,8 @@ stdenv.mkDerivation rec {
     echo "
     @set UPDATED 1 January 1970
     @set UPDATED-MONTH January 1970
-    @set EDITION ${version}
-    @set VERSION ${version}
+    @set EDITION ${finalAttrs.version}
+    @set VERSION ${finalAttrs.version}
     " > doc/version.texi
   '';
 
@@ -65,6 +66,10 @@ stdenv.mkDerivation rec {
     "man"
   ];
 
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
   meta = with lib; {
     description = "Library for OS-independent CD-ROM and CD image access";
     longDescription = ''
@@ -75,6 +80,13 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.gnu.org/software/libcdio/";
     license = licenses.gpl2Plus;
+    pkgConfigModules = [
+      "libcdio"
+      "libcdio++"
+      "libiso9660"
+      "libiso9660++"
+      "libudf"
+    ];
     platforms = platforms.unix;
   };
-}
+})
