From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] pkgsStatic.libgudev: fix build
Date: Mon, 13 May 2024 16:27:28 +0000
Message-ID: <311409.patch.ff8042515983@nixpkgs.nixlore.dev>
In-Reply-To: <311409@nixpkgs.nixlore.dev>
References: <311409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311409/commits/ff8042515983b75db625af3454f3faa2a5f9ffa9
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgudev/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
index 99ca086792fb..0da42d832f05 100644
--- a/pkgs/development/libraries/libgudev/default.nix
+++ b/pkgs/development/libraries/libgudev/default.nix
@@ -6,11 +6,13 @@
 , ninja
 , udev
 , glib
+, glibcLocales
+, umockdev
 , gnome
 , vala
 , gobject-introspection
-, glibcLocales
-, umockdev
+, buildPackages
+, withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,9 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     meson
     ninja
-    vala
     glib # for glib-mkenums needed during the build
+  ] ++ lib.optionals withIntrospection [
     gobject-introspection
+    vala
   ];
 
   buildInputs = [
@@ -57,8 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
     umockdev
   ];
 
-  doCheck = true;
-  mesonFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-Dtests=disabled";
+  doCheck = withIntrospection;
+  mesonFlags = [
+    (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonEnable "vapi" withIntrospection)
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
+  ];
 
   passthru = {
     updateScript = gnome.updateScript {
