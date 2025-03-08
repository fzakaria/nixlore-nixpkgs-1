From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imv: use withWindowSystem default value directly
Date: Sat, 08 Mar 2025 17:35:04 +0000
Message-ID: <388255.patch.20aed51958a1@nixpkgs.nixlore.dev>
In-Reply-To: <388255@nixpkgs.nixlore.dev>
References: <388255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388255/commits/20aed51958a11dfdf80b165a1ec375a3a8cd3f64
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imv/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index e0bb48cd5c3e..95b2f8976c93 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -13,7 +13,7 @@
   icu75,
   pango,
   inih,
-  withWindowSystem ? null,
+  withWindowSystem ? if stdenv.hostPlatform.isLinux then "all" else "x11",
   xorg,
   libxkbcommon,
   libGLU,
@@ -38,15 +38,6 @@
 }:
 
 let
-  # default value of withWindowSystem
-  withWindowSystem' =
-    if withWindowSystem != null then
-      withWindowSystem
-    else if stdenv.hostPlatform.isLinux then
-      "all"
-    else
-      "x11";
-
   windowSystems = {
     all = windowSystems.x11 ++ windowSystems.wayland;
     x11 = [
@@ -76,7 +67,7 @@ let
 in
 
 # check that given window system is valid
-assert lib.assertOneOf "withWindowSystem" withWindowSystem' (builtins.attrNames windowSystems);
+assert lib.assertOneOf "withWindowSystem" withWindowSystem (builtins.attrNames windowSystems);
 # check that every given backend is valid
 assert builtins.all (
   b: lib.assertOneOf "each backend" b (builtins.attrNames backends)
@@ -98,7 +89,7 @@ stdenv.mkDerivation rec {
   };
 
   mesonFlags = [
-    "-Dwindows=${withWindowSystem'}"
+    "-Dwindows=${withWindowSystem}"
     "-Dtest=enabled"
     "-Dman=enabled"
   ] ++ backendFlags;
@@ -122,7 +113,7 @@ stdenv.mkDerivation rec {
       pango
       inih
     ]
-    ++ windowSystems."${withWindowSystem'}"
+    ++ windowSystems."${withWindowSystem}"
     ++ builtins.map (b: backends."${b}") withBackends;
 
   patches = [
@@ -138,7 +129,7 @@ stdenv.mkDerivation rec {
     install -Dm644 ../files/imv.desktop $out/share/applications/
   '';
 
-  postFixup = lib.optionalString (withWindowSystem' == "all") ''
+  postFixup = lib.optionalString (withWindowSystem == "all") ''
     # The `bin/imv` script assumes imv-wayland or imv-x11 in PATH,
     # so we have to fix those to the binaries we installed into the /nix/store
 
