From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/93] gnome-color-manager: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:06 +0000
Message-ID: <333917.patch.138941d672ee@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/138941d672ee443281aec00f52a892abb96438ff
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 .../bu/budgie-control-center/package.nix      |  3 +-
 .../0001-Fix-build-with-Exiv2-0.28.patch      | 73 ++++++++++++++++++
 .../gn/gnome-color-manager/package.nix        | 73 ++++++++++++++++++
 .../0001-Fix-build-with-Exiv2-0.28.patch      | 73 ------------------
 .../core/gnome-color-manager/default.nix      | 74 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 7 files changed, 150 insertions(+), 151 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
 create mode 100644 pkgs/by-name/gn/gnome-color-manager/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
 delete mode 100644 pkgs/desktops/gnome/core/gnome-color-manager/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 2f11e37b87e7..9b17226a5bf1 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -376,7 +376,7 @@ in
             nixos-background-info
             pkgs.gnome-backgrounds
             gnome-bluetooth
-            gnome-color-manager
+            pkgs.gnome-color-manager
             gnome-control-center
             gnome-shell-extensions
             pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index 65feaa196b9b..418a4d5493f1 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -21,6 +21,7 @@
   glib-networking,
   glibc,
   gnome,
+  gnome-color-manager,
   gnome-desktop,
   gnome-user-share,
   gsettings-desktop-schemas,
@@ -78,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     (substituteAll {
       src = ./paths.patch;
       budgie_desktop = budgie-desktop;
-      gcm = gnome.gnome-color-manager;
+      gcm = gnome-color-manager;
       inherit
         cups
         glibc
diff --git a/pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch b/pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
new file mode 100644
index 000000000000..96688c8d8086
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
@@ -0,0 +1,73 @@
+From 0417f60c7e760e1ebc6acd3dc23818b38c3929e7 Mon Sep 17 00:00:00 2001
+From: Weijia Wang <contact@weijia.wang>
+Date: Mon, 7 Aug 2023 21:51:30 +0200
+Subject: [PATCH] Fix build with Exiv2 0.28
+
+---
+ src/gcm-helper-exiv.cpp | 20 ++++++++++++++++++--
+ 1 file changed, 18 insertions(+), 2 deletions(-)
+
+diff --git a/src/gcm-helper-exiv.cpp b/src/gcm-helper-exiv.cpp
+index 7ec69948..23c8b320 100644
+--- a/src/gcm-helper-exiv.cpp
++++ b/src/gcm-helper-exiv.cpp
+@@ -22,6 +22,10 @@
+ #include <exiv2/image.hpp>
+ #include <exiv2/exif.hpp>
+ 
++#if EXIV2_MAJOR_VERSION >= 1 || (EXIV2_MAJOR_VERSION == 0 && EXIV2_MINOR_VERSION >= 28)
++#define HAVE_EXIV2_0_28
++#endif
++
+ #if EXIV2_MAJOR_VERSION >= 1 || (EXIV2_MAJOR_VERSION == 0 && EXIV2_MINOR_VERSION >= 27)
+ #define HAVE_EXIV2_ERROR_CODE
+ #include <exiv2/error.hpp>
+@@ -33,7 +37,11 @@
+ int
+ main (int argc, char* const argv[])
+ {
++#ifdef HAVE_EXIV2_0_28
++	Exiv2::Image::UniquePtr image;
++#else
+ 	Exiv2::Image::AutoPtr image;
++#endif
+ 	Exiv2::ExifData exifData;
+ 	std::string filename;
+ 	std::string make;
+@@ -57,7 +65,9 @@ main (int argc, char* const argv[])
+ 		if (argc == 2)
+ 			filename = argv[1];
+ 		if (filename.empty())
+-#ifdef HAVE_EXIV2_ERROR_CODE
++#ifdef HAVE_EXIV2_0_28
++			throw Exiv2::Error(Exiv2::ErrorCode::kerErrorMessage, "No filename specified");
++#elif defined(HAVE_EXIV2_ERROR_CODE)
+ 			throw Exiv2::Error(Exiv2::kerErrorMessage, "No filename specified");
+ #else
+ 			throw Exiv2::Error(1, "No filename specified");
+@@ -70,7 +80,9 @@ main (int argc, char* const argv[])
+ 		if (exifData.empty()) {
+ 			std::string error(argv[1]);
+ 			error += ": No Exif data found in the file";
+-#ifdef HAVE_EXIV2_ERROR_CODE
++#ifdef HAVE_EXIV2_0_28
++			throw Exiv2::Error(Exiv2::ErrorCode::kerErrorMessage, error);
++#elif defined(HAVE_EXIV2_ERROR_CODE)
+ 			throw Exiv2::Error(Exiv2::kerErrorMessage, error);
+ #else
+ 			throw Exiv2::Error(1, error);
+@@ -89,7 +101,11 @@ main (int argc, char* const argv[])
+ 		std::cout << model << "\n";
+ 		std::cout << make << "\n";
+ 		std::cout << serial << "\n";
++#ifdef HAVE_EXIV2_0_28
++	} catch (Exiv2::Error& e) {
++#else
+ 	} catch (Exiv2::AnyError& e) {
++#endif
+ 		std::cout << "Failed to load: " << e << "\n";
+ 		retval = -1;
+ 	}
+-- 
+2.39.2 (Apple Git-143)
+
diff --git a/pkgs/by-name/gn/gnome-color-manager/package.nix b/pkgs/by-name/gn/gnome-color-manager/package.nix
new file mode 100644
index 000000000000..eddc4c5d432f
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-color-manager/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  itstool,
+  desktop-file-utils,
+  gnome,
+  glib,
+  gtk3,
+  libexif,
+  libtiff,
+  colord,
+  colord-gtk,
+  libcanberra-gtk3,
+  lcms2,
+  vte,
+  exiv2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-color-manager";
+  version = "3.32.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-color-manager/${lib.versions.majorMinor version}/gnome-color-manager-${version}.tar.xz";
+    sha256 = "1vpxa2zjz3lkq9ldjg0fl65db9s6b4kcs8nyaqfz3jygma7ifg3w";
+  };
+
+  patches = [ ./0001-Fix-build-with-Exiv2-0.28.patch ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    glib
+    itstool
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    libexif
+    libtiff
+    colord
+    colord-gtk
+    libcanberra-gtk3
+    lcms2
+    vte
+    exiv2
+  ];
+
+  strictDeps = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gnome-color-manager";
+      freeze = true;
+    };
+  };
+
+  meta = with lib; {
+    description = "Set of graphical utilities for color management to be used in the GNOME desktop";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/core/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch b/pkgs/desktops/gnome/core/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
deleted file mode 100644
index 96688c8d8086..000000000000
--- a/pkgs/desktops/gnome/core/gnome-color-manager/0001-Fix-build-with-Exiv2-0.28.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-From 0417f60c7e760e1ebc6acd3dc23818b38c3929e7 Mon Sep 17 00:00:00 2001
-From: Weijia Wang <contact@weijia.wang>
-Date: Mon, 7 Aug 2023 21:51:30 +0200
-Subject: [PATCH] Fix build with Exiv2 0.28
-
----
- src/gcm-helper-exiv.cpp | 20 ++++++++++++++++++--
- 1 file changed, 18 insertions(+), 2 deletions(-)
-
-diff --git a/src/gcm-helper-exiv.cpp b/src/gcm-helper-exiv.cpp
-index 7ec69948..23c8b320 100644
---- a/src/gcm-helper-exiv.cpp
-+++ b/src/gcm-helper-exiv.cpp
-@@ -22,6 +22,10 @@
- #include <exiv2/image.hpp>
- #include <exiv2/exif.hpp>
- 
-+#if EXIV2_MAJOR_VERSION >= 1 || (EXIV2_MAJOR_VERSION == 0 && EXIV2_MINOR_VERSION >= 28)
-+#define HAVE_EXIV2_0_28
-+#endif
-+
- #if EXIV2_MAJOR_VERSION >= 1 || (EXIV2_MAJOR_VERSION == 0 && EXIV2_MINOR_VERSION >= 27)
- #define HAVE_EXIV2_ERROR_CODE
- #include <exiv2/error.hpp>
-@@ -33,7 +37,11 @@
- int
- main (int argc, char* const argv[])
- {
-+#ifdef HAVE_EXIV2_0_28
-+	Exiv2::Image::UniquePtr image;
-+#else
- 	Exiv2::Image::AutoPtr image;
-+#endif
- 	Exiv2::ExifData exifData;
- 	std::string filename;
- 	std::string make;
-@@ -57,7 +65,9 @@ main (int argc, char* const argv[])
- 		if (argc == 2)
- 			filename = argv[1];
- 		if (filename.empty())
--#ifdef HAVE_EXIV2_ERROR_CODE
-+#ifdef HAVE_EXIV2_0_28
-+			throw Exiv2::Error(Exiv2::ErrorCode::kerErrorMessage, "No filename specified");
-+#elif defined(HAVE_EXIV2_ERROR_CODE)
- 			throw Exiv2::Error(Exiv2::kerErrorMessage, "No filename specified");
- #else
- 			throw Exiv2::Error(1, "No filename specified");
-@@ -70,7 +80,9 @@ main (int argc, char* const argv[])
- 		if (exifData.empty()) {
- 			std::string error(argv[1]);
- 			error += ": No Exif data found in the file";
--#ifdef HAVE_EXIV2_ERROR_CODE
-+#ifdef HAVE_EXIV2_0_28
-+			throw Exiv2::Error(Exiv2::ErrorCode::kerErrorMessage, error);
-+#elif defined(HAVE_EXIV2_ERROR_CODE)
- 			throw Exiv2::Error(Exiv2::kerErrorMessage, error);
- #else
- 			throw Exiv2::Error(1, error);
-@@ -89,7 +101,11 @@ main (int argc, char* const argv[])
- 		std::cout << model << "\n";
- 		std::cout << make << "\n";
- 		std::cout << serial << "\n";
-+#ifdef HAVE_EXIV2_0_28
-+	} catch (Exiv2::Error& e) {
-+#else
- 	} catch (Exiv2::AnyError& e) {
-+#endif
- 		std::cout << "Failed to load: " << e << "\n";
- 		retval = -1;
- 	}
--- 
-2.39.2 (Apple Git-143)
-
diff --git a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix b/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
deleted file mode 100644
index afdf6cf3fe92..000000000000
--- a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gettext,
-  itstool,
-  desktop-file-utils,
-  gnome,
-  glib,
-  gtk3,
-  libexif,
-  libtiff,
-  colord,
-  colord-gtk,
-  libcanberra-gtk3,
-  lcms2,
-  vte,
-  exiv2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-color-manager";
-  version = "3.32.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-color-manager/${lib.versions.majorMinor version}/gnome-color-manager-${version}.tar.xz";
-    sha256 = "1vpxa2zjz3lkq9ldjg0fl65db9s6b4kcs8nyaqfz3jygma7ifg3w";
-  };
-
-  patches = [ ./0001-Fix-build-with-Exiv2-0.28.patch ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    glib
-    itstool
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libexif
-    libtiff
-    colord
-    colord-gtk
-    libcanberra-gtk3
-    lcms2
-    vte
-    exiv2
-  ];
-
-  strictDeps = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-color-manager";
-      attrPath = "gnome.gnome-color-manager";
-      freeze = true;
-    };
-  };
-
-  meta = with lib; {
-    description = "Set of graphical utilities for color management to be used in the GNOME desktop";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index ae530b3e6c04..6a4827fae437 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -28,8 +28,6 @@ in
 
   gnome-bluetooth_1_0 = callPackage ./core/gnome-bluetooth/1.0 { };
 
-  gnome-color-manager = callPackage ./core/gnome-color-manager { };
-
   gnome-control-center = callPackage ./core/gnome-control-center { };
 
   gnome-initial-setup = callPackage ./core/gnome-initial-setup { };
@@ -164,6 +162,7 @@ in
   gnome-boxes = lib.warn "The ‘gnome.gnome-boxes’ was moved to top-level. Please use ‘pkgs.gnome-boxes’ directly." pkgs.gnome-boxes; # Added on 2024-08-11.
   gnome-characters = lib.warn "The ‘gnome.gnome-characters’ was moved to top-level. Please use ‘pkgs.gnome-characters’ directly." pkgs.gnome-characters; # Added on 2024-08-11.
   gnome-clocks = lib.warn "The ‘gnome.gnome-clocks’ was moved to top-level. Please use ‘pkgs.gnome-clocks’ directly." pkgs.gnome-clocks; # Added on 2024-08-11.
+  gnome-color-manager = lib.warn "The ‘gnome.gnome-color-manager’ was moved to top-level. Please use ‘pkgs.gnome-color-manager’ directly." pkgs.gnome-color-manager; # Added on 2024-08-11.
   gnome-common = lib.warn "The ‘gnome.gnome-common’ was moved to top-level. Please use ‘pkgs.gnome-common’ directly." pkgs.gnome-common; # Added on 2024-06-22.
   gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
   gnome-calendar = lib.warn "The ‘gnome.gnome-calendar’ was moved to top-level. Please use ‘pkgs.gnome-calendar’ directly." pkgs.gnome-calendar; # Added on 2024-06-22.
