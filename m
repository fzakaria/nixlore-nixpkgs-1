From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] kipi removal
Date: Sun, 22 Dec 2024 16:28:12 +0000
Message-ID: <367400.patch.cc6036b6a4e7@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/cc6036b6a4e720207e8ce8949efde9a89b9c66d8
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/gwenview/default.nix |  5 -----
 pkgs/applications/kde/spectacle.nix        |  7 -------
 pkgs/kde/generated/projects.json           | 14 +-------------
 3 files changed, 1 insertion(+), 25 deletions(-)

diff --git a/pkgs/applications/kde/gwenview/default.nix b/pkgs/applications/kde/gwenview/default.nix
index 13dc1b52a60b..d6cae4e5b13d 100644
--- a/pkgs/applications/kde/gwenview/default.nix
+++ b/pkgs/applications/kde/gwenview/default.nix
@@ -9,11 +9,9 @@
   baloo,
   kactivities,
   kio,
-  kipi-plugins,
   kitemmodels,
   kparts,
   libkdcraw,
-  libkipi,
   phonon,
   qtimageformats,
   qtsvg,
@@ -55,7 +53,6 @@ mkDerivation {
     kitemmodels
     kparts
     libkdcraw
-    libkipi
     phonon
     exiv2
     lcms2
@@ -70,8 +67,6 @@ mkDerivation {
     wayland-protocols
   ];
   propagatedUserEnvPkgs = [
-    kipi-plugins
-    libkipi
     (lib.getBin kinit)
   ];
 }
diff --git a/pkgs/applications/kde/spectacle.nix b/pkgs/applications/kde/spectacle.nix
index 657af4cbc26b..f7eaaf89115a 100644
--- a/pkgs/applications/kde/spectacle.nix
+++ b/pkgs/applications/kde/spectacle.nix
@@ -10,13 +10,11 @@
   kdbusaddons,
   kdeclarative,
   kio,
-  kipi-plugins,
   knotifications,
   kscreen,
   kwidgetsaddons,
   kwindowsystem,
   kxmlgui,
-  libkipi,
   qtx11extras,
   knewstuff,
   kwayland,
@@ -54,7 +52,6 @@ mkDerivation {
     kwidgetsaddons
     kwindowsystem
     kxmlgui
-    libkipi
     qtx11extras
     xcb-util-cursor
     knewstuff
@@ -79,10 +76,6 @@ mkDerivation {
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  propagatedUserEnvPkgs = [
-    kipi-plugins
-    libkipi
-  ];
   meta = with lib; {
     homepage = "https://apps.kde.org/spectacle/";
     description = "Screenshot capture utility";
diff --git a/pkgs/kde/generated/projects.json b/pkgs/kde/generated/projects.json
index 3307433dd64a..6bbdc87b3ef2 100644
--- a/pkgs/kde/generated/projects.json
+++ b/pkgs/kde/generated/projects.json
@@ -2771,12 +2771,6 @@
     "project_path": "kde/kdenetwork/kio-zeroconf",
     "repo_path": "network/kio-zeroconf"
   },
-  "kipi-plugins": {
-    "description": "Plugins extending KDE graphics apps, e.g. with import/export capabilities",
-    "name": "kipi-plugins",
-    "project_path": "kde/kdegraphics/kipi-plugins",
-    "repo_path": "graphics/kipi-plugins"
-  },
   "kirigami": {
     "description": "A QtQuick based components set",
     "name": "kirigami",
@@ -4439,12 +4433,6 @@
     "project_path": "playground/libs/libkimageannotator",
     "repo_path": "libraries/libkimageannotator"
   },
-  "libkipi": {
-    "description": "Qt/C++ interface to use kipi-plugins from KDE image management programs",
-    "name": "libkipi",
-    "project_path": "kde/kdegraphics/libs/libkipi",
-    "repo_path": "graphics/libkipi"
-  },
   "libkleo": {
     "description": "Library that provides cryptography support for mails",
     "name": "libkleo",
@@ -8213,4 +8201,4 @@
     "project_path": "third-party/zxing-cpp",
     "repo_path": null
   }
-}
\ No newline at end of file
+}
