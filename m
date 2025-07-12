From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haruna: migrate to by-name
Date: Sat, 12 Jul 2025 17:10:08 +0000
Message-ID: <424642.patch.13cddab9f371@nixpkgs.nixlore.dev>
In-Reply-To: <424642@nixpkgs.nixlore.dev>
References: <424642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424642/commits/13cddab9f3719e51509c2b1c3433bbd9537fc4ee
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haruna: fix rebuild on linux
---
 pkgs/applications/video/haruna/default.nix | 89 ----------------------
 pkgs/by-name/ha/haruna/package.nix         | 75 ++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 75 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/video/haruna/default.nix
 create mode 100644 pkgs/by-name/ha/haruna/package.nix

diff --git a/pkgs/applications/video/haruna/default.nix b/pkgs/applications/video/haruna/default.nix
deleted file mode 100644
index 4d4fbee44a14..000000000000
--- a/pkgs/applications/video/haruna/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  breeze-icons,
-  breeze,
-  cmake,
-  extra-cmake-modules,
-  ffmpeg-headless,
-  kconfig,
-  kcoreaddons,
-  kfilemetadata,
-  ki18n,
-  kiconthemes,
-  kio,
-  kirigami,
-  kxmlgui,
-  kdoctools,
-  mpvqt,
-  pkg-config,
-  wrapQtAppsHook,
-  qqc2-desktop-style,
-  qtbase,
-  yt-dlp,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "haruna";
-  version = "1.4.0";
-
-  src = fetchFromGitLab {
-    owner = "multimedia";
-    repo = "haruna";
-    rev = "v${version}";
-    hash = "sha256-7983qZ7c3i8Ilyvu36t02zeIcVO96PXGNLH3wq6JsvI=";
-    domain = "invent.kde.org";
-  };
-
-  postPatch = ''
-    substituteInPlace src/application.cpp \
-      --replace '"yt-dlp"' '"${lib.getExe yt-dlp}"'
-  '';
-
-  buildInputs = [
-    breeze-icons
-    breeze
-    qqc2-desktop-style
-    yt-dlp
-
-    ffmpeg-headless
-    kconfig
-    kcoreaddons
-    kfilemetadata
-    ki18n
-    kiconthemes
-    kio
-    kirigami
-    kxmlgui
-    kdoctools
-    mpvqt
-    qtbase
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  meta = with lib; {
-    homepage = "https://invent.kde.org/multimedia/haruna";
-    description = "Open source video player built with Qt/QML and libmpv";
-    license = with licenses; [
-      bsd3
-      cc-by-40
-      cc-by-sa-40
-      cc0
-      gpl2Plus
-      gpl3Plus
-      wtfpl
-    ];
-    maintainers = with maintainers; [
-      jojosch
-      kashw2
-    ];
-    mainProgram = "haruna";
-  };
-}
diff --git a/pkgs/by-name/ha/haruna/package.nix b/pkgs/by-name/ha/haruna/package.nix
new file mode 100644
index 000000000000..220d54c80a8c
--- /dev/null
+++ b/pkgs/by-name/ha/haruna/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  ffmpeg-headless,
+  kdePackages,
+  pkg-config,
+  qt6,
+  yt-dlp,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "haruna";
+  version = "1.4.0";
+
+  src = fetchFromGitLab {
+    owner = "multimedia";
+    repo = "haruna";
+    rev = "v${version}";
+    hash = "sha256-7983qZ7c3i8Ilyvu36t02zeIcVO96PXGNLH3wq6JsvI=";
+    domain = "invent.kde.org";
+  };
+
+  postPatch = ''
+    substituteInPlace src/application.cpp \
+      --replace '"yt-dlp"' '"${lib.getExe yt-dlp}"'
+  '';
+
+  buildInputs = [
+    kdePackages.breeze-icons
+    kdePackages.breeze
+    kdePackages.qqc2-desktop-style
+    yt-dlp
+
+    ffmpeg-headless
+    kdePackages.kconfig
+    kdePackages.kcoreaddons
+    kdePackages.kfilemetadata
+    kdePackages.ki18n
+    kdePackages.kiconthemes
+    kdePackages.kio
+    kdePackages.kirigami
+    kdePackages.kxmlgui
+    kdePackages.kdoctools
+    kdePackages.mpvqt
+    qt6.qtbase
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  meta = {
+    homepage = "https://invent.kde.org/multimedia/haruna";
+    description = "Open source video player built with Qt/QML and libmpv";
+    license = with lib.licenses; [
+      bsd3
+      cc-by-40
+      cc-by-sa-40
+      cc0
+      gpl2Plus
+      gpl3Plus
+      wtfpl
+    ];
+    maintainers = with lib.maintainers; [
+      jojosch
+      kashw2
+    ];
+    mainProgram = "haruna";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec37fae6958d..3ff765bfc843 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12121,8 +12121,6 @@ with pkgs;
     };
   };
 
-  haruna = kdePackages.callPackage ../applications/video/haruna { };
-
   input-leap = qt6Packages.callPackage ../applications/misc/input-leap {
     avahi = avahi.override { withLibdnssdCompat = true; };
   };
