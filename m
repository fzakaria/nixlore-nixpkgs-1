From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] qstopmotion: cleanup, use sfml_2
Date: Fri, 07 Mar 2025 00:25:19 +0000
Message-ID: <387764.patch.6340e5d7ef39@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/6340e5d7ef39e6663ac601b7436e791366def23f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qstopmotion/package.nix | 99 ++++++++++++-------------
 1 file changed, 46 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/qs/qstopmotion/package.nix b/pkgs/by-name/qs/qstopmotion/package.nix
index d27ec5adc485..83913cf2905a 100644
--- a/pkgs/by-name/qs/qstopmotion/package.nix
+++ b/pkgs/by-name/qs/qstopmotion/package.nix
@@ -1,78 +1,73 @@
 {
   lib,
   stdenv,
-  libsForQt5,
   fetchurl,
-  ffmpeg,
-  guvcview,
+
+  # nativeBuildInputs
   cmake,
-  ninja,
-  libxml2,
+  extra-cmake-modules,
   gettext,
-  pkg-config,
-  libgphoto2,
   gphoto2,
-  v4l-utils,
+  libgphoto2,
+  libsForQt5,
   libv4l,
+  libxml2,
+  ninja,
+  pkg-config,
+
+  # buildInputs
+  guvcview,
   pcre,
-  extra-cmake-modules,
-}:
+  v4l-utils,
 
-let
-  guvcview' = guvcview.override {
-    useQt = true;
-    useGtk = false;
-  };
+  ffmpeg,
+}:
 
-  inherit (libsForQt5)
-    qtbase
-    qtmultimedia
-    qtquickcontrols
-    qtimageformats
-    qtxmlpatterns
-    qwt
-    ;
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qstopmotion";
   version = "2.5.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/${pname}/Version_${
-      builtins.replaceStrings [ "." ] [ "_" ] version
-    }/${pname}-${version}-Source.tar.gz";
-    sha256 = "sha256-jyBUyadkSuQKXOrr5XZ1jy6of1Qw8S2HPxuOrPc7RnE=";
+    url = "mirror://sourceforge/project/qstopmotion/Version_${
+      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }/qstopmotion-${finalAttrs.version}-Source.tar.gz";
+    hash = "sha256-jyBUyadkSuQKXOrr5XZ1jy6of1Qw8S2HPxuOrPc7RnE=";
   };
 
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtquickcontrols
-    qtimageformats
-    qtxmlpatterns
-    v4l-utils
-    libv4l
-    pcre
-    guvcview'
-    qwt
-  ];
-
   nativeBuildInputs = [
-    pkg-config
     cmake
     extra-cmake-modules
-    ninja
     gettext
-    libgphoto2
     gphoto2
+    libgphoto2
+    libsForQt5.wrapQtAppsHook
+    libv4l
     libxml2
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    (guvcview.override {
+      useQt = true;
+      useGtk = false;
+    })
+    libsForQt5.qtbase
+    libsForQt5.qtimageformats
+    libsForQt5.qtmultimedia
+    libsForQt5.qtquickcontrols
+    libsForQt5.qtxmlpatterns
+    libsForQt5.qwt
     libv4l
+    pcre
+    v4l-utils
   ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml" \
-                "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml Multimedia"
+      --replace-fail \
+        "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml" \
+        "find_package(Qt5 REQUIRED COMPONENTS Core Widgets Xml Multimedia"
     grep -rl 'qwt' . | xargs sed -i 's@<qwt/qwt_slider.h>@<qwt_slider.h>@g'
   '';
 
@@ -83,7 +78,7 @@ stdenv.mkDerivation rec {
     (lib.makeBinPath [ ffmpeg ])
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.qstopmotion.org";
     description = "Create stopmotion animation with a (web)camera";
     longDescription = ''
@@ -92,11 +87,9 @@ stdenv.mkDerivation rec {
       imported from a camera or from the harddrive and export the
       animation to different video formats such as mpeg or avi.
     '';
-
     license = lib.licenses.gpl2Plus;
-    maintainers = [ maintainers.leenaars ];
-    broken = stdenv.hostPlatform.isAarch64;
+    maintainers = [ lib.maintainers.leenaars ];
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
     mainProgram = "qstopmotion";
   };
-}
+})
