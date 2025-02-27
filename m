From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] liblzf: remove non default keys from mkDerivation
Date: Thu, 27 Feb 2025 23:09:40 +0000
Message-ID: <385666.patch.05221c935ab2@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666/commits/05221c935ab2ade0d6c328caed2032bc6d8e09d0
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblzf/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index b1edd536a1e1..3bfd028b6ee3 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -12,10 +12,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblzf";
   version = "3.6";
-  shlib_version = "1:0:0"; # for libtool
-
   # used for changelog
-  cvsTag = "rel-${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
 
   src = fetchurl {
     url = "http://dist.schmorp.de/liblzf/liblzf-${finalAttrs.version}.tar.gz";
@@ -54,10 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
         Libs: -L$${libdir} -llzf
         Cflags: -I$${includedir}
       '';
+      shlib_version = "1:0:0";
     in
     ''
       echo "${finalAttrs.version}" > VERSION
-      echo "${finalAttrs.shlib_version}" > VERSION_INFO
+      echo "${shlib_version}" > VERSION_INFO
       cp ${./Makefile.am} ./Makefile.am
       cp ${pkgConfigIn} ./liblzf.pc.in
     '';
@@ -121,7 +119,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "http://cvs.schmorp.de/liblzf/Changes?pathrev=rel-$finalAttrs.cvsTag}";
+    changelog =
+      "http://cvs.schmorp.de/liblzf/Changes?pathrev=rel-"
+      + builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
     description = "Small data compression library";
     downloadPage = "http://dist.schmorp.de/liblzf/";
     homepage = "http://software.schmorp.de/pkg/liblzf.html";
