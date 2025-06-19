From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfburn: 0.7.2 -> 0.8.0
Date: Thu, 19 Jun 2025 15:43:55 +0000
Message-ID: <418185.patch.51d4495ae763@nixpkgs.nixlore.dev>
In-Reply-To: <418185@nixpkgs.nixlore.dev>
References: <418185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418185/commits/51d4495ae763e99fede1a09cfc268e9cf1e248fa
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfburn/-/compare/xfburn-0.7.2...xfburn-0.8.0
---
 .../xfce/applications/xfburn/default.nix      | 48 ++++++++++++++-----
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfburn/default.nix b/pkgs/desktops/xfce/applications/xfburn/default.nix
index 8ebcca1aa114..a3b816c1a65d 100644
--- a/pkgs/desktops/xfce/applications/xfburn/default.nix
+++ b/pkgs/desktops/xfce/applications/xfburn/default.nix
@@ -1,7 +1,14 @@
 {
-  mkXfceDerivation,
+  stdenv,
   lib,
+  fetchFromGitLab,
   docbook_xsl,
+  glib,
+  libxslt,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
   exo,
   gst_all_1,
   gtk3,
@@ -9,24 +16,37 @@
   libgudev,
   libisofs,
   libxfce4ui,
-  libxslt,
+  libxfce4util,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfburn";
-  version = "0.7.2";
-  odd-unstable = false;
+  version = "0.8.0";
 
-  sha256 = "sha256-eJ+MxNdJiDTLW4GhrwgQIyFuOSTWsF34Oet9HJAtIqI=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "xfburn";
+    tag = "xfburn-${finalAttrs.version}";
+    hash = "sha256-10MjUxy1Ul6CVLdEWFnjppgsI4fAUWqkT2azJBzp0/Q=";
+  };
+
+  strictDeps = true;
 
   nativeBuildInputs = [
-    libxslt
     docbook_xsl
+    glib # glib-genmarshal
+    libxslt # xsltproc
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     exo
+    glib
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gtk3
@@ -34,11 +54,17 @@ mkXfceDerivation {
     libgudev
     libisofs
     libxfce4ui
+    libxfce4util
   ];
 
-  meta = with lib; {
+  passthru.updateScript = gitUpdater { rev-prefix = "xfburn-"; };
+
+  meta = {
     description = "Disc burner and project creator for Xfce";
+    homepage = "https://gitlab.xfce.org/apps/xfburn";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "xfburn";
-    teams = [ teams.xfce ];
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
   };
-}
+})
