From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/s6-rc/default.nix
Date: Tue, 19 Mar 2024 23:07:51 +0000
Message-ID: <297289.patch.eadb7dd51418@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/eadb7dd5141896d4125de964ea0c028e736a9514
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/s6-rc/default.nix           | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-rc/default.nix b/pkgs/development/skaware-packages/s6-rc/default.nix
index 586f04ddff94..2c104d219577 100644
--- a/pkgs/development/skaware-packages/s6-rc/default.nix
+++ b/pkgs/development/skaware-packages/s6-rc/default.nix
@@ -1,6 +1,16 @@
 { lib, stdenv, skawarePackages, targetPackages }:
 
-with skawarePackages;
+let
+  inherit (lib) optionalString platforms;
+
+  inherit (skawarePackages)
+    buildPackage
+    execline
+    s6
+    s6-rc
+    skalibs
+    ;
+in
 
 buildPackage {
   pname = "s6-rc";
@@ -8,7 +18,7 @@ buildPackage {
   sha256 = "AL36WW+nFhUS6XLskoKiq9j9DjHwkXe616K8PY8oOYI=";
 
   description = "A service manager for s6-based systems";
-  platforms = lib.platforms.unix;
+  platforms = platforms.unix;
 
   outputs = [ "bin" "lib" "dev" "doc" "out" ];
 
@@ -42,7 +52,7 @@ buildPackage {
   # only time hostPlatform != targetPlatform.  When that happens we
   # modify s6-rc-compile to use the configuration headers for the
   # system we're cross-compiling for.
-  postConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
+  postConfigure = optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
     substituteInPlace src/s6-rc/s6-rc-compile.c \
         --replace '<execline/config.h>' '"${targetPackages.execline.dev}/include/execline/config.h"' \
         --replace '<s6/config.h>' '"${targetPackages.s6.dev}/include/s6/config.h"' \
