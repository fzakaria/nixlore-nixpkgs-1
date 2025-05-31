From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xfce.xfce4-taskmanager: 1.5.8 -> 1.6.0
Date: Sat, 31 May 2025 16:02:06 +0000
Message-ID: <412702.patch.53cfda6c6447@nixpkgs.nixlore.dev>
In-Reply-To: <412702@nixpkgs.nixlore.dev>
References: <412702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412702/commits/53cfda6c64474cfa6390b6f1de6b831cd30ce361
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-taskmanager/-/compare/xfce4-taskmanager-1.5.8...xfce4-taskmanager-1.6.0
---
 .../xfce4-taskmanager/default.nix             | 46 ++++++++++++++-----
 1 file changed, 35 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix b/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix
index 8c2f33e687be..f6e5273c7282 100644
--- a/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix
@@ -1,41 +1,65 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
-  exo,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
   glib,
   gtk3,
   libxfce4ui,
+  libxfce4util,
   xfconf,
   libwnck,
   libX11,
   libXmu,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-taskmanager";
-  version = "1.5.8";
-  odd-unstable = false;
+  version = "1.6.0";
 
-  sha256 = "sha256-A2L41YdIpFnbAjQOp+/sJu1oUX9V7jxLsWY7b21frjY=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfce4-taskmanager";
+    tag = "xfce4-taskmanager-${finalAttrs.version}";
+    hash = "sha256-HQsZ7SmOX8Z5yuQUe+AvQFx+HVWNRRHEO7dE5DnfT/8=";
+  };
+
+  strictDeps = true;
 
   nativeBuildInputs = [
-    exo
+    gettext
+    glib # glib-compile-resources
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     glib
     gtk3
     libxfce4ui
+    libxfce4util
     xfconf
     libwnck
     libX11
     libXmu
   ];
 
-  meta = with lib; {
+  passthru.updateScript = gitUpdater { rev-prefix = "xfce4-taskmanager-"; };
+
+  meta = {
     description = "Easy to use task manager for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/xfce4-taskmanager";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "xfce4-taskmanager";
-    teams = [ teams.xfce ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
   };
-}
+})
