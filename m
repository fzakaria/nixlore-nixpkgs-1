From: "Vaios K" <jjacke@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Thu, 03 Jul 2025 16:51:18 +0000
Message-ID: <422147.patch.03d69c47dd97@nixpkgs.nixlore.dev>
In-Reply-To: <422147@nixpkgs.nixlore.dev>
References: <422147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422147/commits/03d69c47dd970d6b423633a06110360b255821cc
X-GitHub-Login: jjacke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added support for postgresql database backend
---
 pkgs/by-name/cl/clightning/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index fb8c81e800d1..f30352e50af4 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -19,6 +19,7 @@
   sqlite,
   zlib,
   jq,
+  postgresql
 }:
 let
   py3 = python3.withPackages (p: [
@@ -62,12 +63,20 @@ stdenv.mkDerivation rec {
     sqlite
     zlib
     jq
+    postgresql
   ];
 
   # this causes some python trouble on a darwin host so we skip this step.
   # also we have to tell libwally-core to use sed instead of gsed.
-  postPatch =
-    if !stdenv.hostPlatform.isDarwin then
+  postPatch = ''
+      # Force PostgreSQL detection in configure script
+    sed -i configure \
+      -e '/We need a database, but neither sqlite3 nor postgres found/c\echo "PostgreSQL forced via Nix build"' \
+      -e 's/^HAVE_POSTGRES=.*/HAVE_POSTGRES=1/' \
+      -e "s|^POSTGRES_INCLUDE=.*|POSTGRES_INCLUDE=\"-I${postgresql.dev}/include\"|" \
+      -e "s|^POSTGRES_LDLIBS=.*|POSTGRES_LDLIBS=\"-L${postgresql.lib}/lib -lpq\"|"
+  '' +
+    (if !stdenv.hostPlatform.isDarwin then
       ''
         patchShebangs \
           tools/generate-wire.py \
@@ -80,7 +89,7 @@ stdenv.mkDerivation rec {
       ''
         substituteInPlace external/libwally-core/tools/autogen.sh --replace gsed sed && \
         substituteInPlace external/libwally-core/configure.ac --replace gsed sed
-      '';
+      '');
 
   configureFlags = [ "--disable-valgrind" ];
 
@@ -107,6 +116,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       jb55
       prusnak
+      jjacke13
     ];
     license = licenses.mit;
     platforms = platforms.linux ++ platforms.darwin;
