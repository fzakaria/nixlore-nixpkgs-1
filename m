From: "Vaios K" <jjacke@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update package.nix
Date: Thu, 03 Jul 2025 17:06:37 +0000
Message-ID: <422149.patch.424c0245c983@nixpkgs.nixlore.dev>
In-Reply-To: <422149@nixpkgs.nixlore.dev>
References: <422149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422149/commits/424c0245c98362ef9b06554870225c4caf0bb3f3
X-GitHub-Login: jjacke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added postgresql database support to clightning
---
 pkgs/by-name/cl/clightning/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index fb8c81e800d1..8b9969f31c4d 100644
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
@@ -62,12 +63,21 @@ stdenv.mkDerivation rec {
     sqlite
     zlib
     jq
+    postgresql
   ];
 
   # this causes some python trouble on a darwin host so we skip this step.
   # also we have to tell libwally-core to use sed instead of gsed.
-  postPatch =
-    if !stdenv.hostPlatform.isDarwin then
+  # also, postgresql support is forced via Nix build by linking its libraries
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
@@ -80,7 +90,7 @@ stdenv.mkDerivation rec {
       ''
         substituteInPlace external/libwally-core/tools/autogen.sh --replace gsed sed && \
         substituteInPlace external/libwally-core/configure.ac --replace gsed sed
-      '';
+      '');
 
   configureFlags = [ "--disable-valgrind" ];
 
@@ -107,6 +117,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       jb55
       prusnak
+      jjacke13
     ];
     license = licenses.mit;
     platforms = platforms.linux ++ platforms.darwin;
