From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xfce.thunar-vcs-plugin: 0.3.0 -> 0.4.0
Date: Mon, 26 May 2025 15:39:59 +0000
Message-ID: <411149.patch.edef01f504e0@nixpkgs.nixlore.dev>
In-Reply-To: <411149@nixpkgs.nixlore.dev>
References: <411149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411149/commits/edef01f504e0edbb8030102560c164ddd93f73ed
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/thunar-vcs-plugin/-/compare/thunar-vcs-plugin-0.3.0...thunar-vcs-plugin-0.4.0
---
 .../xfce/thunar-plugins/vcs/default.nix       | 47 ++++++++++++++++---
 1 file changed, 40 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix b/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
index ca61c18632ec..defbd834841b 100644
--- a/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
+++ b/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
@@ -1,8 +1,15 @@
 {
+  stdenv,
   lib,
-  mkXfceDerivation,
+  fetchFromGitLab,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
   thunar,
   exo,
+  libxfce4ui,
   libxfce4util,
   gtk3,
   glib,
@@ -10,19 +17,36 @@
   apr,
   aprutil,
   withSubversion ? false,
+  gitUpdater,
 }:
-mkXfceDerivation {
-  category = "thunar-plugins";
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "thunar-vcs-plugin";
-  version = "0.3.0";
-  odd-unstable = false;
+  version = "0.4.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "thunar-plugins";
+    repo = "thunar-vcs-plugin";
+    tag = "thunar-vcs-plugin-${finalAttrs.version}";
+    hash = "sha256-VuTTao46/3JNzCHv7phCC8DCy9rjlEcMuGmGiIOSsMM=";
+  };
 
-  sha256 = "sha256-e9t6lIsvaV/2AAL/7I4Pbcokvy7Lp2+D9sJefTZqB1g=";
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
 
   buildInputs =
     [
       thunar
       exo
+      libxfce4ui
       libxfce4util
       gtk3
       glib
@@ -33,9 +57,18 @@ mkXfceDerivation {
       subversion
     ];
 
+  mesonFlags = [
+    (lib.mesonEnable "svn" withSubversion)
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "thunar-vcs-plugin-"; };
+
   meta = {
     description = "Thunar plugin providing support for Subversion and Git";
+    homepage = "https://gitlab.xfce.org/thunar-plugins/thunar-vcs-plugin";
+    license = lib.licenses.lgpl2Only;
     maintainers = with lib.maintainers; [ lordmzte ];
     teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
   };
-}
+})
