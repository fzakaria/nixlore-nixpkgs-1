From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.mousepad: 0.6.3 -> 0.6.4
Date: Tue, 25 Mar 2025 14:27:01 +0000
Message-ID: <393090.patch.eda30e62e21b@nixpkgs.nixlore.dev>
In-Reply-To: <393090@nixpkgs.nixlore.dev>
References: <393090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393090/commits/eda30e62e21b6e9ddd8f9791dfe02a67b3d0006d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/mousepad/-/compare/mousepad-0.6.3...mousepad-0.6.4

Meson is now the preferred build system.
---
 .../xfce/applications/mousepad/default.nix    | 50 +++++++++++++------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/mousepad/default.nix b/pkgs/desktops/xfce/applications/mousepad/default.nix
index 310f863b8658..98dc771ded7a 100644
--- a/pkgs/desktops/xfce/applications/mousepad/default.nix
+++ b/pkgs/desktops/xfce/applications/mousepad/default.nix
@@ -1,33 +1,48 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
-  gobject-introspection,
+  fetchFromGitLab,
   glib,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  gspell,
   gtk3,
   gtksourceview4,
-  gspell,
   libxfce4ui,
   xfconf,
   enablePolkit ? true,
   polkit,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "mousepad";
-  version = "0.6.3";
-  odd-unstable = false;
+  version = "0.6.4";
 
-  sha256 = "sha256-L1txMS86lOEE9tOPTIOr1Gh4lwH7krnAeq4f3yS5kN0=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "mousepad";
+    tag = "mousepad-${finalAttrs.version}";
+    hash = "sha256-6ddPma6B4hNgtILavJFz/wtSzLViABkluZ5BTXpbcEE=";
+  };
 
-  nativeBuildInputs = [ gobject-introspection ];
+  nativeBuildInputs = [
+    glib # glib-compile-schemas
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
 
   buildInputs =
     [
       glib
+      gspell
       gtk3
       gtksourceview4
-      gspell
       libxfce4ui # for shortcut plugin
       xfconf # required by libxfce4kbd-private-3
     ]
@@ -35,12 +50,17 @@ mkXfceDerivation {
       polkit
     ];
 
-  # Use the GSettings keyfile backend rather than DConf
-  configureFlags = [ "--enable-keyfile-settings" ];
+  # Use the GSettings keyfile backend rather than the default
+  mesonFlags = [ "-Dkeyfile-settings=true" ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "mousepad-"; };
 
-  meta = with lib; {
+  meta = {
     description = "Simple text editor for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/mousepad";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "mousepad";
-    maintainers = with maintainers; [ ] ++ teams.xfce.members;
+    maintainers = lib.teams.xfce.members;
+    platforms = lib.platforms.linux;
   };
-}
+})
