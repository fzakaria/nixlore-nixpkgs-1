From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rep-gtk: fix build on gcc-14 & modernize
Date: Sun, 23 Feb 2025 17:21:56 +0000
Message-ID: <384557.patch.ca2ba227c929@nixpkgs.nixlore.dev>
In-Reply-To: <384557@nixpkgs.nixlore.dev>
References: <384557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384557/commits/ca2ba227c929b08f38b176883812c680a266cf3d
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rep-gtk/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/re/rep-gtk/package.nix b/pkgs/by-name/re/rep-gtk/package.nix
index 1d619b62c3fd..1535968e6d7d 100644
--- a/pkgs/by-name/re/rep-gtk/package.nix
+++ b/pkgs/by-name/re/rep-gtk/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoreconfHook,
   gtk2-x11,
   librep,
@@ -12,9 +12,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "rep-gtk";
   version = "0.90.8.3";
 
-  src = fetchurl {
-    url = "https://download.tuxfamily.org/librep/rep-gtk/rep-gtk_${finalAttrs.version}.tar.xz";
-    hash = "sha256-qWV120V5Tu/QVkFylno47y1/7DriZExHjp99VLmf80E=";
+  src = fetchFromGitHub {
+    owner = "SawfishWM";
+    repo = "rep-gtk";
+    tag = "rep-gtk-${finalAttrs.version}";
+    hash = "sha256-vEhs7QsQUdeEiHZ6AOri6+SLz3Lq/s6j8rALhY0Xqsc=";
   };
 
   nativeBuildInputs = [
@@ -29,13 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [
-      "-Wno-error=implicit-function-declaration"
-      "-Wno-error=int-conversion"
-    ]
-  );
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=int-conversion"
+    "-Wno-error=incompatible-pointer-types"
+  ];
 
   patchPhase = ''
     sed -e 's|installdir=$(repexecdir)|installdir=$(libdir)/rep|g' -i Makefile.in
@@ -49,4 +51,3 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
   };
 })
-# TODO: investigate fetchFromGithub
