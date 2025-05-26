From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xfce.thunar-archive-plugin: 0.5.3 -> 0.6.0
Date: Mon, 26 May 2025 15:39:57 +0000
Message-ID: <411149.patch.79d51420d444@nixpkgs.nixlore.dev>
In-Reply-To: <411149@nixpkgs.nixlore.dev>
References: <411149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411149/commits/79d51420d444f67ed55d0b4fc7532b8616b3811b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/thunar-archive-plugin/-/compare/thunar-archive-plugin-0.5.3...thunar-archive-plugin-0.6.0
---
 .../xfce/thunar-plugins/archive/default.nix   | 43 +++++++++++++------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
index c7a46404c9d8..0a544de1728c 100644
--- a/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
+++ b/pkgs/desktops/xfce/thunar-plugins/archive/default.nix
@@ -1,38 +1,53 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
   gtk3,
   thunar,
-  exo,
   libxfce4util,
   gettext,
+  gitUpdater,
 }:
 
-mkXfceDerivation {
-  category = "thunar-plugins";
+stdenv.mkDerivation (finalAttrs: {
   pname = "thunar-archive-plugin";
-  version = "0.5.3";
-  odd-unstable = false;
+  version = "0.6.0";
 
-  sha256 = "sha256-9EjEQml/Xdj/jCtC4ZuGdmpeNnOqUWJOqoVzLuxzG6s=";
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "thunar-plugins";
+    repo = "thunar-archive-plugin";
+    tag = "thunar-archive-plugin-${finalAttrs.version}";
+    hash = "sha256-/WLkEqzFAKpB7z8mWSgufo4Qbj6KP3Ax8MWVZxIwDs0=";
+  };
+
+  strictDeps = true;
 
   nativeBuildInputs = [
     gettext
+    meson
+    ninja
+    pkg-config
   ];
 
   buildInputs = [
     thunar
-    exo
+    glib
     gtk3
     libxfce4util
   ];
 
-  preConfigure = ''
-    ./autogen.sh
-  '';
+  passthru.updateScript = gitUpdater { rev-prefix = "thunar-archive-plugin-"; };
 
-  meta = with lib; {
+  meta = {
     description = "Thunar plugin providing file context menus for archives";
-    teams = [ teams.xfce ];
+    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-archive-plugin";
+    license = lib.licenses.lgpl2Only;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
   };
-}
+})
