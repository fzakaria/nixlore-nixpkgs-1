From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appstream: fix static
Date: Tue, 11 Feb 2025 19:00:45 +0000
Message-ID: <381251.patch.314c3e26a4ca@nixpkgs.nixlore.dev>
In-Reply-To: <381251@nixpkgs.nixlore.dev>
References: <381251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381251/commits/314c3e26a4ca7467cdf649b24b7b04a1394132c4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/appstream/default.nix           | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index d4d0e26adb08..011dd75151bf 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -1,7 +1,9 @@
 { lib
 , stdenv
+, buildPackages
 , replaceVars
 , fetchFromGitHub
+, fetchpatch
 , meson
 , mesonEmulatorHook
 , appstream
@@ -32,6 +34,9 @@
 , systemd
 , nixosTests
 , testers
+, withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 }:
 
@@ -56,6 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Allow installing installed tests to a separate output.
     ./installed-tests-path.patch
+
+    (fetchpatch {
+      name = "static.patch";
+      url = "https://github.com/ximion/appstream/commit/90675d8853188f65897d2453346cb0acd531b58f.patch";
+      hash = "sha256-d3h5h7B/MP3Sun5YwYCqMHcw4PMMwg1YS/S9vsMzkQ4=";
+    })
   ];
 
   strictDeps = true;
@@ -74,13 +85,16 @@ stdenv.mkDerivation (finalAttrs: {
     xmlto
     docbook-xsl-nons
     docbook_xml_dtd_45
-    gobject-introspection
+    glib
     itstool
-    vala
     gperf
   ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
+  ] ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
     appstream
+  ] ++ lib.optionals withIntrospection [
+    gobject-introspection
+    vala
   ];
 
   buildInputs = [
@@ -102,10 +116,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dapidocs=false"
+    "-Dc_args=-Wno-error=missing-include-dirs"
     "-Ddocs=false"
     "-Dvapi=true"
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
     "-Dcompose=true"
+    (lib.mesonBool "gir" withIntrospection)
   ] ++ lib.optionals (!withSystemd) [
     "-Dsystemd=false"
   ];
