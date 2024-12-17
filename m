From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-user-share: fix cross compilation
Date: Tue, 17 Dec 2024 08:06:25 +0000
Message-ID: <365810.patch.7136bb1158df@nixpkgs.nixlore.dev>
In-Reply-To: <365810@nixpkgs.nixlore.dev>
References: <365810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365810/commits/7136bb1158dfa46d3b02ba050ad31f6351c0826e
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-user-share/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-user-share/package.nix b/pkgs/by-name/gn/gnome-user-share/package.nix
index 5a281dbe7828..013174691c91 100644
--- a/pkgs/by-name/gn/gnome-user-share/package.nix
+++ b/pkgs/by-name/gn/gnome-user-share/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  buildPackages,
   gettext,
   meson,
   ninja,
@@ -28,11 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-H6wbuIAN+kitnD4ZaQ9+EOZ6T5lNnLF8rh0b3/yRRLo=";
   };
 
-  preConfigure = ''
-    sed -e 's,^LoadModule dnssd_module.\+,LoadModule dnssd_module ${mod_dnssd}/modules/mod_dnssd.so,' \
-      -e 's,''${HTTP_MODULES_PATH},${apacheHttpd}/modules,' \
-      -i data/dav_user_2.4.conf
-  '';
+  preConfigure =
+    ''
+      sed -e 's,^LoadModule dnssd_module.\+,LoadModule dnssd_module ${mod_dnssd}/modules/mod_dnssd.so,' \
+        -e 's,''${HTTP_MODULES_PATH},${apacheHttpd}/modules,' \
+        -i data/dav_user_2.4.conf
+    ''
+    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      substituteInPlace meson.build --replace-fail \
+        "run_command([httpd, '-v']" \
+        "run_command(['${stdenv.hostPlatform.emulator buildPackages}', httpd, '-v']"
+    '';
 
   mesonFlags = [
     "-Dhttpd=${apacheHttpd.out}/bin/httpd"
@@ -45,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     gettext
+    glib # for glib-compile-schemas
     itstool
     libxml2
     wrapGAppsNoGuiHook
@@ -56,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  strictDeps = true;
 
   passthru = {
     updateScript = gnome.updateScript {
