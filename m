From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ragelDev: 7.0.0.12 -> 7.0.4-unstable-2023-03-13
Date: Sun, 23 Feb 2025 12:56:08 +0000
Message-ID: <384509.patch.9b5833e6227a@nixpkgs.nixlore.dev>
In-Reply-To: <384509@nixpkgs.nixlore.dev>
References: <384509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384509/commits/9b5833e6227aef3f7fe0515e03f519ab9b254541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/ragel/default.nix           | 54 ++++++++++++-------
 1 file changed, 36 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/parsing/ragel/default.nix b/pkgs/development/tools/parsing/ragel/default.nix
index 949c282ecd73..b4417487b38e 100644
--- a/pkgs/development/tools/parsing/ragel/default.nix
+++ b/pkgs/development/tools/parsing/ragel/default.nix
@@ -2,10 +2,13 @@
   lib,
   stdenv,
   fetchurl,
+  fetchFromGitHub,
   fig2dev,
   texliveSmall,
   ghostscript,
   colm,
+  bash,
+  autoreconfHook,
   build-manual ? false,
 }:
 
@@ -13,59 +16,74 @@ let
   generic =
     {
       version,
-      sha256,
+      src,
+      dev ? false,
       broken ? false,
       license,
     }:
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation {
       pname = "ragel";
-      inherit version;
+      inherit version src;
 
-      src = fetchurl {
-        url = "https://www.colm.net/files/ragel/${pname}-${version}.tar.gz";
-        inherit sha256;
-      };
-
-      buildInputs = lib.optionals build-manual [
+      buildInputs = lib.optionals (build-manual || dev) [
         fig2dev
         ghostscript
         texliveSmall
       ];
 
-      preConfigure = lib.optionalString build-manual ''
-        sed -i "s/build_manual=no/build_manual=yes/g" DIST
+      postPatch = lib.optionalString dev ''
+        find . -type f -exec sed -i 's|^#!/bin/bash|#!${lib.getExe bash}|' {} \;
       '';
 
+      preConfigure =
+        lib.optionalString (build-manual && (!dev)) ''
+          sed -i "s/build_manual=no/build_manual=yes/g" DIST
+        ''
+        + lib.optionalString dev ''
+          ./autogen.sh
+        '';
+
       configureFlags = [ "--with-colm=${colm}" ];
 
       env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu++98";
 
+      nativeBuildInputs = lib.optionals dev [ autoreconfHook ];
+
       doCheck = true;
 
       enableParallelBuilding = true;
 
-      meta = with lib; {
+      meta = {
         homepage = "https://www.colm.net/open-source/ragel/";
         description = "State machine compiler";
         mainProgram = "ragel";
         inherit broken license;
-        platforms = platforms.unix;
-        maintainers = with maintainers; [ pSub ];
+        platforms = lib.platforms.unix;
+        maintainers = with lib.maintainers; [ pSub ];
       };
     };
 
 in
 
 {
-  ragelStable = generic {
+  ragelStable = generic rec {
     version = "6.10";
-    sha256 = "0gvcsl62gh6sg73nwaxav4a5ja23zcnyxncdcdnqa2yjcpdnw5az";
+    src = fetchurl {
+      url = "https://www.colm.net/files/ragel/ragel-${version}.tar.gz";
+      hash = "sha256-XxVu22XSC4VtY43Z7i37QyhZFNmqK27HedrAJwzVbD8=";
+    };
     license = lib.licenses.gpl2;
   };
 
   ragelDev = generic {
-    version = "7.0.0.12";
-    sha256 = "0x3si355lv6q051lgpg8bpclpiq5brpri5lv3p8kk2qhzfbyz69r";
+    version = "7.0.4-unstable-2023-03-13";
+    src = fetchFromGitHub {
+      owner = "adrian-thurston";
+      repo = "ragel";
+      rev = "65540b65ff09330b0293423e3fecc44e63f30614";
+      hash = "sha256-6xo4upfjvJvA9DwM9iNF5BZ5e1jYZ49G83vQ2RTkV3E=";
+    };
+    dev = true;
     license = lib.licenses.mit;
     broken = stdenv.hostPlatform.isDarwin;
   };
