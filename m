From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] qstopmotion: move to by-name
Date: Fri, 07 Mar 2025 00:25:18 +0000
Message-ID: <387764.patch.8ae06245997d@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/8ae06245997d4f80932ed74c8f79d1c246e1a91b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/qstopmotion/default.nix             |  93 ----------------
 pkgs/by-name/qs/qstopmotion/package.nix       | 102 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   7 --
 3 files changed, 102 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/video/qstopmotion/default.nix
 create mode 100644 pkgs/by-name/qs/qstopmotion/package.nix

diff --git a/pkgs/applications/video/qstopmotion/default.nix b/pkgs/applications/video/qstopmotion/default.nix
deleted file mode 100644
index 6d28bc8417a2..000000000000
--- a/pkgs/applications/video/qstopmotion/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkDerivation,
-  fetchurl,
-  qtbase,
-  qtmultimedia,
-  qtquickcontrols,
-  qtimageformats,
-  qtxmlpatterns,
-  ffmpeg,
-  guvcview,
-  cmake,
-  ninja,
-  libxml2,
-  gettext,
-  pkg-config,
-  libgphoto2,
-  gphoto2,
-  v4l-utils,
-  libv4l,
-  pcre,
-  qwt,
-  extra-cmake-modules,
-}:
-
-mkDerivation rec {
-  pname = "qstopmotion";
-  version = "2.5.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/${pname}/Version_${
-      builtins.replaceStrings [ "." ] [ "_" ] version
-    }/${pname}-${version}-Source.tar.gz";
-    sha256 = "sha256-jyBUyadkSuQKXOrr5XZ1jy6of1Qw8S2HPxuOrPc7RnE=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtquickcontrols
-    qtimageformats
-    qtxmlpatterns
-    v4l-utils
-    libv4l
-    pcre
-    guvcview
-    qwt
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    extra-cmake-modules
-    ninja
-    gettext
-    libgphoto2
-    gphoto2
-    libxml2
-    libv4l
-  ];
-
-  patchPhase = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml" \
-                "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml Multimedia"
-    grep -rl 'qwt' . | xargs sed -i 's@<qwt/qwt_slider.h>@<qwt_slider.h>@g'
-  '';
-
-  qtWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ ffmpeg ])
-  ];
-
-  meta = with lib; {
-    homepage = "http://www.qstopmotion.org";
-    description = "Create stopmotion animation with a (web)camera";
-    longDescription = ''
-      Qstopmotion is a tool to create stopmotion
-      animation. Its users are able to create stop-motions from pictures
-      imported from a camera or from the harddrive and export the
-      animation to different video formats such as mpeg or avi.
-    '';
-
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ maintainers.leenaars ];
-    broken = stdenv.hostPlatform.isAarch64;
-    platforms = lib.platforms.gnu ++ lib.platforms.linux;
-    mainProgram = "qstopmotion";
-  };
-}
diff --git a/pkgs/by-name/qs/qstopmotion/package.nix b/pkgs/by-name/qs/qstopmotion/package.nix
new file mode 100644
index 000000000000..d27ec5adc485
--- /dev/null
+++ b/pkgs/by-name/qs/qstopmotion/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  libsForQt5,
+  fetchurl,
+  ffmpeg,
+  guvcview,
+  cmake,
+  ninja,
+  libxml2,
+  gettext,
+  pkg-config,
+  libgphoto2,
+  gphoto2,
+  v4l-utils,
+  libv4l,
+  pcre,
+  extra-cmake-modules,
+}:
+
+let
+  guvcview' = guvcview.override {
+    useQt = true;
+    useGtk = false;
+  };
+
+  inherit (libsForQt5)
+    qtbase
+    qtmultimedia
+    qtquickcontrols
+    qtimageformats
+    qtxmlpatterns
+    qwt
+    ;
+in
+stdenv.mkDerivation rec {
+  pname = "qstopmotion";
+  version = "2.5.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/${pname}/Version_${
+      builtins.replaceStrings [ "." ] [ "_" ] version
+    }/${pname}-${version}-Source.tar.gz";
+    sha256 = "sha256-jyBUyadkSuQKXOrr5XZ1jy6of1Qw8S2HPxuOrPc7RnE=";
+  };
+
+  buildInputs = [
+    qtbase
+    qtmultimedia
+    qtquickcontrols
+    qtimageformats
+    qtxmlpatterns
+    v4l-utils
+    libv4l
+    pcre
+    guvcview'
+    qwt
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    extra-cmake-modules
+    ninja
+    gettext
+    libgphoto2
+    gphoto2
+    libxml2
+    libv4l
+  ];
+
+  patchPhase = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml" \
+                "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml Multimedia"
+    grep -rl 'qwt' . | xargs sed -i 's@<qwt/qwt_slider.h>@<qwt_slider.h>@g'
+  '';
+
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg ])
+  ];
+
+  meta = with lib; {
+    homepage = "http://www.qstopmotion.org";
+    description = "Create stopmotion animation with a (web)camera";
+    longDescription = ''
+      Qstopmotion is a tool to create stopmotion
+      animation. Its users are able to create stop-motions from pictures
+      imported from a camera or from the harddrive and export the
+      animation to different video formats such as mpeg or avi.
+    '';
+
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ maintainers.leenaars ];
+    broken = stdenv.hostPlatform.isAarch64;
+    platforms = lib.platforms.gnu ++ lib.platforms.linux;
+    mainProgram = "qstopmotion";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c233383dd4f6..d0b482a25875 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14687,13 +14687,6 @@ with pkgs;
 
   qsyncthingtray = libsForQt5.callPackage ../applications/misc/qsyncthingtray { };
 
-  qstopmotion = libsForQt5.callPackage ../applications/video/qstopmotion {
-    guvcview = guvcview.override {
-      useQt = true;
-      useGtk = false;
-    };
-  };
-
   qsudo = libsForQt5.callPackage ../applications/misc/qsudo { };
 
   qsynth = libsForQt5.callPackage ../applications/audio/qsynth { };
