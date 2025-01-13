From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stellarsolver, kstars: switch to qt6, by-name path
Date: Mon, 13 Jan 2025 23:48:33 +0000
Message-ID: <373588.patch.aedb73028621@nixpkgs.nixlore.dev>
In-Reply-To: <373588@nixpkgs.nixlore.dev>
References: <373588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373588/commits/aedb73028621b7d2e71434ac5593c0bffc83ce78
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/kstars/default.nix      | 106 ------------------
 pkgs/by-name/ks/kstars/package.nix            |  94 ++++++++++++++++
 pkgs/by-name/st/stellarsolver/package.nix     |  46 ++++++++
 .../astronomy/stellarsolver/default.nix       |  44 --------
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 140 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/applications/science/astronomy/kstars/default.nix
 create mode 100644 pkgs/by-name/ks/kstars/package.nix
 create mode 100644 pkgs/by-name/st/stellarsolver/package.nix
 delete mode 100644 pkgs/development/libraries/science/astronomy/stellarsolver/default.nix

diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
deleted file mode 100644
index 205981c1b005..000000000000
--- a/pkgs/applications/science/astronomy/kstars/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  extra-cmake-modules,
-  fetchurl,
-  kconfig,
-  kdoctools,
-  kguiaddons,
-  ki18n,
-  kinit,
-  kiconthemes,
-  kio,
-  knewstuff,
-  kplotting,
-  kwidgetsaddons,
-  kxmlgui,
-  knotifyconfig,
-  qtx11extras,
-  qtwebsockets,
-  qtkeychain,
-  qtdatavis3d,
-  wrapQtAppsHook,
-  breeze-icons,
-  libsecret,
-  eigen,
-  zlib,
-  cfitsio,
-  indi-full,
-  xplanet,
-  libnova,
-  libraw,
-  gsl,
-  wcslib,
-  stellarsolver,
-  libxisf,
-  curl,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kstars";
-  version = "3.7.4";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
-    hash = "sha256-WdVsPCwDQWW/NIRehuqk5f8rgtucAbGLSbmwZLMLiHM=";
-  };
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    kconfig
-    kdoctools
-    kguiaddons
-    ki18n
-    kinit
-    kiconthemes
-    kio
-    knewstuff
-    kplotting
-    kwidgetsaddons
-    kxmlgui
-    knotifyconfig
-    qtx11extras
-    qtwebsockets
-    qtkeychain
-    qtdatavis3d
-    breeze-icons
-    libsecret
-    eigen
-    zlib
-    cfitsio
-    indi-full
-    xplanet
-    libnova
-    libraw
-    gsl
-    wcslib
-    stellarsolver
-    libxisf
-    curl
-  ];
-
-  cmakeFlags = [
-    "-DINDI_PREFIX=${indi-full}"
-    "-DXPLANET_PREFIX=${xplanet}"
-  ];
-
-  meta = with lib; {
-    description = "Virtual planetarium astronomy software";
-    mainProgram = "kstars";
-    homepage = "https://kde.org/applications/education/org.kde.kstars";
-    longDescription = ''
-      It provides an accurate graphical simulation of the night sky, from any location on Earth, at any date and time.
-      The display includes up to 100 million stars, 13.000 deep-sky objects, all 8 planets, the Sun and Moon, and thousands of comets, asteroids, supernovae, and satellites.
-      For students and teachers, it supports adjustable simulation speeds in order to view phenomena that happen over long timescales, the KStars Astrocalculator to predict conjunctions, and many common astronomical calculations.
-    '';
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      timput
-      hjones2199
-    ];
-  };
-})
diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
new file mode 100644
index 000000000000..4c50167e7f3f
--- /dev/null
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cfitsio,
+  cmake,
+  curl,
+  eigen,
+  gsl,
+  indi-full,
+  kdePackages,
+  libnova,
+  libraw,
+  libsecret,
+  libxisf,
+  opencv,
+  stellarsolver,
+  wcslib,
+  xplanet,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kstars";
+  version = "3.7.4";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kstars/${finalAttrs.version}/kstars-${finalAttrs.version}.tar.xz";
+    hash = "sha256-WdVsPCwDQWW/NIRehuqk5f8rgtucAbGLSbmwZLMLiHM=";
+  };
+
+  nativeBuildInputs = with kdePackages; [
+    extra-cmake-modules
+    kdoctools
+    wrapQtAppsHook
+    cmake
+  ];
+  buildInputs = with kdePackages; [
+    breeze-icons
+    cfitsio
+    curl
+    eigen
+    gsl
+    indi-full
+    kconfig
+    kdoctools
+    kguiaddons
+    ki18n
+    kiconthemes
+    kio
+    knewstuff
+    knotifyconfig
+    kplotting
+    kwidgetsaddons
+    kxmlgui
+    libnova
+    libraw
+    libsecret
+    libxisf
+    opencv
+    qtdatavis3d
+    qtkeychain
+    qtsvg
+    qtwayland
+    qtwebsockets
+    stellarsolver
+    wcslib
+    xplanet
+    zlib
+  ];
+
+  cmakeFlags = with lib.strings; [
+    (cmakeBool "BUILD_QT5" false)
+    (cmakeFeature "INDI_PREFIX" "${indi-full}")
+    (cmakeFeature "XPLANET_PREFIX" "${xplanet}")
+    (cmakeFeature "DATA_INSTALL_DIR" "$out/share/kstars/")
+  ];
+
+  meta = with lib; {
+    description = "Virtual planetarium astronomy software";
+    mainProgram = "kstars";
+    homepage = "https://kde.org/applications/education/org.kde.kstars";
+    longDescription = ''
+      It provides an accurate graphical simulation of the night sky, from any location on Earth, at any date and time.
+      The display includes up to 100 million stars, 13.000 deep-sky objects, all 8 planets, the Sun and Moon, and thousands of comets, asteroids, supernovae, and satellites.
+      For students and teachers, it supports adjustable simulation speeds in order to view phenomena that happen over long timescales, the KStars Astrocalculator to predict conjunctions, and many common astronomical calculations.
+    '';
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      timput
+      hjones2199
+    ];
+  };
+})
diff --git a/pkgs/by-name/st/stellarsolver/package.nix b/pkgs/by-name/st/stellarsolver/package.nix
new file mode 100644
index 000000000000..cf63d55ed9ff
--- /dev/null
+++ b/pkgs/by-name/st/stellarsolver/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  cfitsio,
+  gsl,
+  wcslib,
+  withTester ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stellarsolver";
+  version = "2.6";
+
+  src = fetchFromGitHub {
+    owner = "rlancaste";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    sha256 = "sha256-6WDiHaBhi9POtXynGU/eTeuqZSK81JJeuZv4SxOeVoE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  dontWrapQtApps = true;
+
+  buildInputs = [
+    qt6.qtbase
+    cfitsio
+    gsl
+    wcslib
+  ];
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "BUILD_TESTER" withTester)
+    (lib.strings.cmakeBool "USE_QT5" false)
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rlancaste/stellarsolver";
+    description = "Astrometric plate solving library";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ hjones2199 ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix b/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
deleted file mode 100644
index 6840b2f353d2..000000000000
--- a/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  cfitsio,
-  gsl,
-  wcslib,
-  withTester ? false,
-}:
-
-mkDerivation rec {
-  pname = "stellarsolver";
-  version = "2.6";
-
-  src = fetchFromGitHub {
-    owner = "rlancaste";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-6WDiHaBhi9POtXynGU/eTeuqZSK81JJeuZv4SxOeVoE=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    qtbase
-    cfitsio
-    gsl
-    wcslib
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_TESTER=${if withTester then "on" else "off"}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/rlancaste/stellarsolver";
-    description = "Astrometric plate solving library";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ hjones2199 ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af8b9319566e..c33086cd3a45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3906,8 +3906,6 @@ with pkgs;
 
   ksmoothdock = libsForQt5.callPackage ../applications/misc/ksmoothdock { };
 
-  kstars = libsForQt5.callPackage ../applications/science/astronomy/kstars { };
-
   ligo =
     let ocaml_p = ocaml-ng.ocamlPackages_4_14.overrideScope (self: super: {
       zarith = super.zarith.override { version = "1.13"; };
@@ -17490,8 +17488,6 @@ with pkgs;
 
   stellarium = qt6Packages.callPackage ../applications/science/astronomy/stellarium { };
 
-  stellarsolver = libsForQt5.callPackage ../development/libraries/science/astronomy/stellarsolver { };
-
   tulip = libsForQt5.callPackage ../applications/science/misc/tulip { };
 
   vite = libsForQt5.callPackage ../applications/science/misc/vite { };
