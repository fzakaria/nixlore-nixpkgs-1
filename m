From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xfce.ristretto: 0.13.3 -> 0.13.4
Date: Fri, 28 Mar 2025 13:47:27 +0000
Message-ID: <394009.patch.f202458d54ac@nixpkgs.nixlore.dev>
In-Reply-To: <394009@nixpkgs.nixlore.dev>
References: <394009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394009/commits/f202458d54ac455ce923e479eb05e58aa3bd06f9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/ristretto/-/compare/ristretto-0.13.3...ristretto-0.13.4

Meson is now the preferred build system.
---
 .../xfce/applications/ristretto/default.nix   | 57 ++++++++++++++-----
 1 file changed, 43 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/ristretto/default.nix b/pkgs/desktops/xfce/applications/ristretto/default.nix
index 44ef452b5025..2de8179ce99e 100644
--- a/pkgs/desktops/xfce/applications/ristretto/default.nix
+++ b/pkgs/desktops/xfce/applications/ristretto/default.nix
@@ -1,28 +1,52 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
-  gtk3,
+  fetchFromGitLab,
   glib,
-  gnome,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  cairo,
+  exo,
+  gtk3,
   libexif,
+  libxfce4ui,
+  libxfce4util,
+  xfconf,
+  gnome,
   libheif,
   libjxl,
   librsvg,
-  libxfce4ui,
-  libxfce4util,
   webp-pixbuf-loader,
-  xfconf,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "apps";
+stdenv.mkDerivation (finalAttrs: {
   pname = "ristretto";
-  version = "0.13.3";
-  odd-unstable = false;
+  version = "0.13.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "ristretto";
+    tag = "ristretto-${finalAttrs.version}";
+    hash = "sha256-X0liZddeEOxlo0tyn3Irvo0+MTnMFuvKY2m4h+/EI2E=";
+  };
 
-  sha256 = "sha256-cJMHRN4Wl6Fm0yoVqe0h30ZUlE1+Hw1uEDBHfHXBbC0=";
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # glib-compile-schemas
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
 
   buildInputs = [
+    cairo
+    exo
     glib
     gtk3
     libexif
@@ -46,9 +70,14 @@ mkXfceDerivation {
     }"
   '';
 
-  meta = with lib; {
+  passthru.updateScript = gitUpdater { rev-prefix = "ristretto-"; };
+
+  meta = {
     description = "Fast and lightweight picture-viewer for the Xfce desktop environment";
+    homepage = "https://gitlab.xfce.org/apps/ristretto";
+    license = lib.licenses.gpl2Plus;
     mainProgram = "ristretto";
-    maintainers = with maintainers; [ ] ++ teams.xfce.members;
+    maintainers = lib.teams.xfce.members;
+    platforms = lib.platforms.linux;
   };
-}
+})
