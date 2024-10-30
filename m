From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] saw-tools: format
Date: Wed, 30 Oct 2024 22:36:36 +0000
Message-ID: <352477.patch.13342caa6438@nixpkgs.nixlore.dev>
In-Reply-To: <352477@nixpkgs.nixlore.dev>
References: <352477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352477/commits/13342caa6438459ffd382cd88c6794a53b4ab77f
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saw-tools/package.nix | 43 +++++++++++++++++----------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sa/saw-tools/package.nix b/pkgs/by-name/sa/saw-tools/package.nix
index ca2e3d303571..4efe3de58735 100644
--- a/pkgs/by-name/sa/saw-tools/package.nix
+++ b/pkgs/by-name/sa/saw-tools/package.nix
@@ -1,26 +1,37 @@
-{ lib, stdenv, fetchurl, gmp4, ncurses, zlib, clang }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gmp4,
+  ncurses,
+  zlib,
+  clang,
+}:
 
 let
-  libPath = lib.makeLibraryPath
-    [ stdenv.cc.libc
+  libPath =
+    lib.makeLibraryPath [
+      stdenv.cc.libc
       stdenv.cc.cc
       gmp4
       ncurses
       zlib
-    ] + ":${lib.getLib stdenv.cc.cc}/lib64";
+    ]
+    + ":${lib.getLib stdenv.cc.cc}/lib64";
 
   url = "https://github.com/GaloisInc/saw-script/releases/download";
 
   saw-bin =
-    if stdenv.hostPlatform.system == "i686-linux"
-    then fetchurl {
-      url    = url + "/v0.1.1-dev/saw-0.1.1-dev-2015-07-31-CentOS6-32.tar.gz";
-      sha256 = "126iag5nnvndi78c921z7vjrjfwcspn1hlxwwhzmqm4rvbhhr9v9";
-    }
-    else fetchurl {
-      url    = url + "/v0.1.1-dev/saw-0.1.1-dev-2015-07-31-CentOS6-64.tar.gz";
-      sha256 = "07gyf319v6ama6n1aj96403as04bixi8mbisfy7f7va689zklflr";
-    };
+    if stdenv.hostPlatform.system == "i686-linux" then
+      fetchurl {
+        url = url + "/v0.1.1-dev/saw-0.1.1-dev-2015-07-31-CentOS6-32.tar.gz";
+        sha256 = "126iag5nnvndi78c921z7vjrjfwcspn1hlxwwhzmqm4rvbhhr9v9";
+      }
+    else
+      fetchurl {
+        url = url + "/v0.1.1-dev/saw-0.1.1-dev-2015-07-31-CentOS6-64.tar.gz";
+        sha256 = "07gyf319v6ama6n1aj96403as04bixi8mbisfy7f7va689zklflr";
+      };
 in
 stdenv.mkDerivation {
   pname = "saw-tools";
@@ -50,10 +61,10 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Tools for software verification and analysis";
-    homepage    = "https://saw.galois.com";
+    homepage = "https://saw.galois.com";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license     = lib.licenses.bsd3;
-    platforms   = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.thoughtpolice ];
   };
 }
