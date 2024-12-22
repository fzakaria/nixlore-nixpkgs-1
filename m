From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Slowly work through apps
Date: Sun, 22 Dec 2024 16:28:11 +0000
Message-ID: <367400.patch.2aad00774ab2@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/2aad00774ab28f9b3e444e0e52661866cdabc6e4
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix      |  3 --
 pkgs/applications/kde/kipi-plugins.nix | 44 --------------------------
 pkgs/kde/gear/ghostwriter/default.nix  | 10 ++----
 3 files changed, 2 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/kde/kipi-plugins.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index b77032b0e129..ec7a638ead54 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -149,7 +149,6 @@ let
       kio-admin = callPackage ./kio-admin.nix {};
       kio-extras = callPackage ./kio-extras.nix {};
       kio-gdrive = callPackage ./kio-gdrive.nix {};
-      # kipi-plugins = callPackage ./kipi-plugins.nix {};
       kirigami-gallery = callPackage ./kirigami-gallery.nix {};
       kitinerary = callPackage ./kitinerary.nix {};
       kldap = callPackage ./kldap.nix {};
@@ -170,7 +169,6 @@ let
       knavalbattle = callPackage ./knavalbattle.nix {};
       knetwalk = callPackage ./knetwalk.nix {};
       knights = callPackage ./knights.nix {};
-      knotes = callPackage ./knotes.nix {};
       kolf = callPackage ./kolf.nix {};
       kollision = callPackage ./kollision.nix {};
       kolourpaint = callPackage ./kolourpaint.nix {};
@@ -216,7 +214,6 @@ let
       libkdepim = callPackage ./libkdepim.nix {};
       libkexiv2 = callPackage ./libkexiv2.nix {};
       libkgapi = callPackage ./libkgapi.nix {};
-      libkipi = callPackage ./libkipi.nix {};
       libkleo = callPackage ./libkleo.nix {};
       libkmahjongg = callPackage ./libkmahjongg.nix {};
       libkomparediff2 = callPackage ./libkomparediff2.nix {};
diff --git a/pkgs/applications/kde/kipi-plugins.nix b/pkgs/applications/kde/kipi-plugins.nix
deleted file mode 100644
index a9de8cf2dabb..000000000000
--- a/pkgs/applications/kde/kipi-plugins.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  extra-cmake-modules,
-  karchive,
-  kconfig,
-  ki18n,
-  kiconthemes,
-  kio,
-  kservice,
-  kwindowsystem,
-  kxmlgui,
-  libkipi,
-  qtbase,
-  qtsvg,
-  qtxmlpatterns,
-}:
-
-mkDerivation {
-  pname = "kipi-plugins";
-
-  nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [
-    karchive
-    kconfig
-    ki18n
-    kiconthemes
-    kio
-    kservice
-    kwindowsystem
-    kxmlgui
-    libkipi
-    qtbase
-    qtsvg
-    qtxmlpatterns
-  ];
-
-  meta = {
-    description = "Plugins for KDE-based image applications";
-    license = lib.licenses.gpl2;
-    homepage = "https://github.com/KDE/kipi-plugins";
-    maintainers = with lib.maintainers; [ ttuegel ];
-  };
-}
diff --git a/pkgs/kde/gear/ghostwriter/default.nix b/pkgs/kde/gear/ghostwriter/default.nix
index 1bcb0e004050..46bc201c613f 100644
--- a/pkgs/kde/gear/ghostwriter/default.nix
+++ b/pkgs/kde/gear/ghostwriter/default.nix
@@ -1,14 +1,9 @@
 {
   lib,
   mkKdeDerivation,
-  qtsvg,
-  qttools,
-  qtwebchannel,
-  qtwebengine,
-  qt5compat,
   pkg-config,
   hunspell,
-  kdoctools,
+  kdePackages,
   pandoc,
   multimarkdown,
   cmark,
@@ -17,12 +12,11 @@ mkKdeDerivation {
   pname = "ghostwriter";
 
   extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [
+  extraBuildInputs = with kdePackages; [
     qtsvg
     qttools
     qtwebchannel
     qtwebengine
-    qt5compat
     kdoctools
     hunspell
   ];
