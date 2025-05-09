From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_028/100]_gnome-user-share:_47.2_=E2=86=92_48.alpha.1?=
Date: Fri, 09 May 2025 02:51:31 +0000
Message-ID: <405453.patch.0d8895bf43ad@nixpkgs.nixlore.dev>
In-Reply-To: <405453@nixpkgs.nixlore.dev>
References: <405453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405453/commits/0d8895bf43addd9285c589647157116a003852f7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-user-share/-/compare/47.2...48.alpha.1

- Port to Rust (though it is still a thin wrapper around Apache).
- systemd not really used https://gitlab.gnome.org/GNOME/gnome-user-share/-/commit/cd144d11a70891b051535f0b5be6a2fe6a396340
- Use `substituteInPlace` for patching Apache config.

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/gn/gnome-user-share/package.nix | 60 ++++++++++++++++----
 1 file changed, 50 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-user-share/package.nix b/pkgs/by-name/gn/gnome-user-share/package.nix
index 06c91bfce2df..6d816c9a448f 100644
--- a/pkgs/by-name/gn/gnome-user-share/package.nix
+++ b/pkgs/by-name/gn/gnome-user-share/package.nix
@@ -5,15 +5,19 @@
   gettext,
   meson,
   ninja,
+  rustc,
+  rustPlatform,
+  cargo,
   fetchurl,
   apacheHttpdPackages,
   pkg-config,
   glib,
   libxml2,
-  systemd,
   wrapGAppsNoGuiHook,
   itstool,
   gnome,
+  _experimental-update-script-combinators,
+  common-updater-scripts,
 }:
 
 let
@@ -22,18 +26,28 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-user-share";
-  version = "47.2";
+  version = "48.alpha.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-user-share/${lib.versions.major finalAttrs.version}/gnome-user-share-${finalAttrs.version}.tar.xz";
-    hash = "sha256-H6wbuIAN+kitnD4ZaQ9+EOZ6T5lNnLF8rh0b3/yRRLo=";
+    hash = "sha256-Rh05jFVo3G9iAzmhAX/fZYPFwN4Dsk8BNic8q4hLtnQ=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    name = "gnome-user-share-${finalAttrs.version}";
+    hash = "sha256-tQoP0yBOCesj2kwgBUoqmcVtFttwML2N+wfSULtfC4w=";
   };
 
   preConfigure =
     ''
-      sed -e 's,^LoadModule dnssd_module.\+,LoadModule dnssd_module ${mod_dnssd}/modules/mod_dnssd.so,' \
-        -e 's,''${HTTP_MODULES_PATH},${apacheHttpd}/modules,' \
-        -i data/dav_user_2.4.conf
+      substituteInPlace data/dav_user_2.4.conf \
+        --replace-fail \
+          'LoadModule dnssd_module ''${HTTP_MODULES_PATH}/mod_dnssd.so' \
+          'LoadModule dnssd_module ${mod_dnssd}/modules/mod_dnssd.so' \
+        --replace-fail \
+          '${"$"}{HTTP_MODULES_PATH}' \
+          '${apacheHttpd}/modules'
     ''
     + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       substituteInPlace meson.build --replace-fail \
@@ -51,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     meson
     ninja
+    rustc
+    rustPlatform.cargoSetupHook
+    cargo
     gettext
     glib # for glib-compile-schemas
     itstool
@@ -60,16 +77,39 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemd
   ];
 
   doCheck = true;
   strictDeps = true;
 
   passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-user-share";
-    };
+    updateScript =
+      let
+        updateSource = gnome.updateScript {
+          packageName = "gnome-user-share";
+        };
+
+        updateLockfile = {
+          command = [
+            "sh"
+            "-c"
+            ''
+              PATH=${
+                lib.makeBinPath [
+                  common-updater-scripts
+                ]
+              }
+              update-source-version gnome-user-share --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
+            ''
+          ];
+          # Experimental feature: do not copy!
+          supportedFeatures = [ "silent" ];
+        };
+      in
+      _experimental-update-script-combinators.sequence [
+        updateSource
+        updateLockfile
+      ];
   };
 
   meta = with lib; {
