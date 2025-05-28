From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xfce.parole: 4.18.2 -> 4.20.0
Date: Wed, 28 May 2025 15:55:24 +0000
Message-ID: <411782.patch.910eb26adcb4@nixpkgs.nixlore.dev>
In-Reply-To: <411782@nixpkgs.nixlore.dev>
References: <411782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411782/commits/910eb26adcb45bf94330fcf8da4e6abebe0c0d2c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/parole/-/compare/parole-4.18.2...parole-4.20.0
---
 .../xfce/applications/parole/default.nix      | 57 ++++++++++++++-----
 1 file changed, 42 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/parole/default.nix b/pkgs/desktops/xfce/applications/parole/default.nix
index 59f753cfecf2..f3a5c0de09ae 100644
--- a/pkgs/desktops/xfce/applications/parole/default.nix
+++ b/pkgs/desktops/xfce/applications/parole/default.nix
@@ -1,9 +1,15 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
   dbus,
   dbus-glib,
   gst_all_1,
+  glib,
   gtk3,
   libnotify,
   libX11,
@@ -11,24 +17,40 @@
   libxfce4util,
   taglib,
   xfconf,
+  gitUpdater,
 }:
 
-# Doesn't seem to find H.264 codec even though built with gst-plugins-bad.
-
-mkXfceDerivation {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "parole";
-  version = "4.18.2";
+  version = "4.20.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "parole";
+    tag = "parole-${finalAttrs.version}";
+    hash = "sha256-I1wZsuZ/NM5bH6QTJpwd5WL9cIGNtkAxA2j5vhhdaTE=";
+  };
 
-  sha256 = "sha256-C4dGiMYn51YuASsQeQs3Cbc+KkPqcOrsCMS+dYfP+Ps=";
+  strictDeps = true;
 
-  buildInputs = with gst_all_1; [
+  nativeBuildInputs = [
+    dbus-glib # dbus-binding-tool
+    glib # glib-genmarshal
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
     dbus
     dbus-glib
-    gst-plugins-bad
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
+    glib
     gtk3
     libnotify
     libX11
@@ -38,9 +60,14 @@ mkXfceDerivation {
     xfconf
   ];
 
-  meta = with lib; {
+  passthru.updateScript = gitUpdater { rev-prefix = "parole-"; };
+
+  meta = {
     description = "Modern simple media player";
+    homepage = "https://gitlab.xfce.org/apps/parole";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "parole";
-    teams = [ teams.xfce ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
   };
-}
+})
