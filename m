From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amarok: 3.2.2 -> 3.3.0
Date: Mon, 14 Jul 2025 01:55:00 +0000
Message-ID: <424973.patch.7c4d48ad61b7@nixpkgs.nixlore.dev>
In-Reply-To: <424973@nixpkgs.nixlore.dev>
References: <424973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424973/commits/7c4d48ad61b7053fce8ea8a9374bd2d41aa1c2ae
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/amarok/default.nix | 109 ---------------------
 pkgs/by-name/am/amarok/package.nix         | 105 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   3 -
 3 files changed, 105 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/applications/audio/amarok/default.nix
 create mode 100644 pkgs/by-name/am/amarok/package.nix

diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
deleted file mode 100644
index 75f2d9e807de..000000000000
--- a/pkgs/applications/audio/amarok/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  extra-cmake-modules,
-  kdoctools,
-  qca-qt5,
-  qjson,
-  qtquickcontrols2,
-  qtscript,
-  qtwebengine,
-  karchive,
-  kcmutils,
-  kconfig,
-  kdnssd,
-  kguiaddons,
-  kinit,
-  kirigami2,
-  knewstuff,
-  knotifyconfig,
-  ktexteditor,
-  kwindowsystem,
-  fftw,
-  phonon,
-  plasma-framework,
-  threadweaver,
-  breeze-icons,
-  wrapQtAppsHook,
-  curl,
-  ffmpeg,
-  gdk-pixbuf,
-  libaio,
-  liblastfm,
-  libmtp,
-  loudmouth,
-  lzo,
-  lz4,
-  mariadb-embedded,
-  snappy,
-  taglib,
-  taglib_extras,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "amarok";
-  version = "3.2.2";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/amarok/${finalAttrs.version}/amarok-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-/N48N9H4FezIiTD+bR6k1LCx7Tsz/NMt9VQq+HTdKrA=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-    wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = [
-    qca-qt5
-    qjson
-    qtquickcontrols2
-    qtscript
-    qtwebengine
-    karchive
-    kcmutils
-    kconfig
-    kdnssd
-    kguiaddons
-    kinit
-    kirigami2
-    knewstuff
-    knotifyconfig
-    ktexteditor
-    kwindowsystem
-    phonon
-    plasma-framework
-    threadweaver
-    curl
-    fftw
-    ffmpeg
-    gdk-pixbuf
-    libaio
-    liblastfm
-    libmtp
-    loudmouth
-    lz4
-    lzo
-    mariadb-embedded
-    snappy
-    taglib
-    taglib_extras
-    breeze-icons
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://amarok.kde.org";
-    description = "Powerful music player with an intuitive interface";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-  };
-})
diff --git a/pkgs/by-name/am/amarok/package.nix b/pkgs/by-name/am/amarok/package.nix
new file mode 100644
index 000000000000..0e51fcfc8fc8
--- /dev/null
+++ b/pkgs/by-name/am/amarok/package.nix
@@ -0,0 +1,105 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  kdePackages,
+  fftw,
+  curl,
+  ffmpeg,
+  gdk-pixbuf,
+  gst_all_1,
+  libaio,
+  libmtp,
+  libsysprof-capture,
+  libunwind,
+  loudmouth,
+  lzo,
+  lz4,
+  mariadb-embedded,
+  snappy,
+  taglib,
+  taglib_extras,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amarok";
+  version = "3.3.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/amarok/${finalAttrs.version}/amarok-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Lc5YezwUv5IOpNiQdpZOuXT8Q0VwFHKA/NHkPPFP8aw=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  buildInputs = [
+    curl
+    fftw
+    ffmpeg
+    gdk-pixbuf
+    libaio
+    libmtp
+    libsysprof-capture
+    libunwind
+    loudmouth
+    lz4
+    lzo
+    mariadb-embedded
+    snappy
+    taglib
+    taglib_extras
+  ]
+  ++ (with kdePackages; [
+    qca
+    qt5compat
+    qtbase
+    qtdeclarative
+    qtwebengine
+    kcmutils
+    kcoreaddons
+    kdnssd
+    kio
+    kpackage
+    kstatusnotifieritem
+    ktexteditor
+    threadweaver
+  ])
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+  ]);
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    kdoctools
+    qttools
+    wrapQtAppsHook
+  ]);
+
+  env.LANG = "C.UTF-8";
+
+  postInstall = ''
+    qtWrapperArgs+=(
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+    )
+  '';
+
+  meta = {
+    homepage = "https://amarok.kde.org";
+    description = "Powerful music player with an intuitive interface";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "amarok";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2187a7fa3929..29458537c9de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11588,9 +11588,6 @@ with pkgs;
 
   airwave = libsForQt5.callPackage ../applications/audio/airwave { };
 
-  amarok = libsForQt5.callPackage ../applications/audio/amarok { };
-  amarok-kf5 = amarok; # for compatibility
-
   androidStudioPackages = recurseIntoAttrs (callPackage ../applications/editors/android-studio { });
   android-studio = androidStudioPackages.stable;
   android-studio-full = android-studio.full;
