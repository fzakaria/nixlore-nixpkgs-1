From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lomiri.lomiri-keyboard: Make wrapper that calls maliit-server with suitable envvar
Date: Thu, 26 Jun 2025 10:39:31 +0000
Message-ID: <420192.patch.905956ba9dcf@nixpkgs.nixlore.dev>
In-Reply-To: <420192@nixpkgs.nixlore.dev>
References: <420192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420192/commits/905956ba9dcf35c23c2d61dedb250225c65fb69f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So maliit-server can load its plugin.
---
 .../services/lomiri-keyboard/default.nix      | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-keyboard/default.nix b/pkgs/desktops/lomiri/services/lomiri-keyboard/default.nix
index 7bfca232d5cd..8bb6fbe2c80c 100644
--- a/pkgs/desktops/lomiri/services/lomiri-keyboard/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-keyboard/default.nix
@@ -4,17 +4,37 @@
   fetchFromGitLab,
   fetchpatch,
   anthy,
+  glib,
   gsettings-qt,
   hunspell,
   libchewing,
   libpinyin,
+  lomiri-ui-toolkit,
   maliit-framework,
   pkg-config,
   qmake,
   qtbase,
   qtdeclarative,
+  qtmultimedia,
+  wrapGAppsHook4,
+  wrapQtAppsHook,
+  writeShellApplication,
 }:
 
+let
+  runner = writeShellApplication {
+    name = "lomiri-keyboard";
+    text = ''
+      if [ $# -ne 1 ]; then
+        echo "$0: path-to-maliit-plugins-out"
+        exit 1
+      fi
+
+      PLUGINS_OUT="''${1}"
+      NIX_MALIIT_PLUGINS_DIR="''${PLUGINS_OUT}/lib/maliit" exec ${lib.getExe maliit-framework}
+    '';
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-keyboard";
   version = "1.0.3";
@@ -78,8 +98,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    glib # schema stuff
     pkg-config
     qmake
+    wrapGAppsHook4
+    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -90,8 +113,13 @@ stdenv.mkDerivation (finalAttrs: {
     libpinyin
     maliit-framework
     qtdeclarative
+
+    # QML
+    lomiri-ui-toolkit
+    qtmultimedia
   ];
 
+  dontWrapGApps = true;
   dontWrapQtApps = true;
 
   qmakeFlags =
@@ -120,6 +148,20 @@ stdenv.mkDerivation (finalAttrs: {
       export QT_PLUGIN_PATH=${listToQtVar [ qtbase ] qtbase.qtPluginPrefix}
     '';
 
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s ${lib.getExe runner} $out/bin/lomiri-keyboard
+
+    glib-compile-schemas --strict $out/share/glib-2.0/schemas
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/lomiri-keyboard \
+      --add-flags "$out" \
+      "''${gappsWrapperArgs[@]}" \
+      "''${qtWrapperArgs[@]}"
+  '';
+
   meta = {
     description = "Ubuntu Touch keyboard as maliit plugin";
     homepage = "https://gitlab.com/ubports/development/core/lomiri-keyboard";
