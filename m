From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] qgroundcontrol: move to by-name
Date: Thu, 05 Sep 2024 18:16:46 +0000
Message-ID: <339867.patch.df275267440b@nixpkgs.nixlore.dev>
In-Reply-To: <339867@nixpkgs.nixlore.dev>
References: <339867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339867/commits/df275267440bd5b7bdb7c835417eb038eee9d3e9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../robotics/qgroundcontrol/default.nix       | 82 -------------------
 pkgs/by-name/qg/qgroundcontrol/package.nix    | 82 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 83 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/science/robotics/qgroundcontrol/default.nix
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/package.nix

diff --git a/pkgs/applications/science/robotics/qgroundcontrol/default.nix b/pkgs/applications/science/robotics/qgroundcontrol/default.nix
deleted file mode 100644
index 8caddf7dfcef..000000000000
--- a/pkgs/applications/science/robotics/qgroundcontrol/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, SDL2, qtbase, qtcharts, qtlocation, qtserialport
-, qtsvg, qtquickcontrols2, qtgraphicaleffects, qtspeech, qtx11extras, qmake
-, qttools, gst_all_1, wayland, pkg-config, wrapQtAppsHook }:
-
-stdenv.mkDerivation rec {
-  pname = "qgroundcontrol";
-  version = "4.4.2";
-
-  propagatedBuildInputs = [
-    qtbase qtcharts qtlocation qtserialport qtsvg qtquickcontrols2
-    qtgraphicaleffects qtspeech qtx11extras
-  ];
-
-  gstInputs = with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    (gst-plugins-good.override { qt5Support = true; })
-    gst-plugins-bad
-    gst-libav
-    wayland
-  ];
-
-  buildInputs = [ SDL2 ] ++ gstInputs ++ propagatedBuildInputs;
-  nativeBuildInputs = [ pkg-config qmake qttools wrapQtAppsHook ];
-
-  preConfigure = ''
-    mkdir build
-    cd build
-  '';
-
-  qmakeFlags = [
-    "CONFIG+=StableBuild"
-    # Default install tries to copy Qt files into package
-    "CONFIG+=QGC_DISABLE_BUILD_SETUP"
-    # Tries to download x86_64-only prebuilt binaries
-    "DEFINES+=DISABLE_AIRMAP"
-    "../qgroundcontrol.pro"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    cd ..
-
-    mkdir -p $out/share/applications
-    sed 's/Exec=.*$/Exec=QGroundControl/g' --in-place deploy/qgroundcontrol.desktop
-    cp -v deploy/qgroundcontrol.desktop $out/share/applications
-
-    mkdir -p $out/bin
-    cp -v build/staging/QGroundControl "$out/bin/"
-
-    mkdir -p $out/share/qgroundcontrol
-    cp -rv resources/ $out/share/qgroundcontrol
-
-    mkdir -p $out/share/pixmaps
-    cp -v resources/icons/qgroundcontrol.png $out/share/pixmaps
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  # TODO: package mavlink so we can build from a normal source tarball
-  src = fetchFromGitHub {
-    owner = "mavlink";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-2Bc4uC/2e+PTsvFZ4RjnTzkOiBO9vsYHeLPkcwpDRrg=";
-    fetchSubmodules = true;
-  };
-
-  meta = with lib; {
-    description = "Provides full ground station support and configuration for the PX4 and APM Flight Stacks";
-    homepage = "http://qgroundcontrol.com/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ lopsided98 pandapip1 ];
-    mainProgram = "QGroundControl";
-  };
-}
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
new file mode 100644
index 000000000000..8caddf7dfcef
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -0,0 +1,82 @@
+{ lib, stdenv, fetchFromGitHub, SDL2, qtbase, qtcharts, qtlocation, qtserialport
+, qtsvg, qtquickcontrols2, qtgraphicaleffects, qtspeech, qtx11extras, qmake
+, qttools, gst_all_1, wayland, pkg-config, wrapQtAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "qgroundcontrol";
+  version = "4.4.2";
+
+  propagatedBuildInputs = [
+    qtbase qtcharts qtlocation qtserialport qtsvg qtquickcontrols2
+    qtgraphicaleffects qtspeech qtx11extras
+  ];
+
+  gstInputs = with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    (gst-plugins-good.override { qt5Support = true; })
+    gst-plugins-bad
+    gst-libav
+    wayland
+  ];
+
+  buildInputs = [ SDL2 ] ++ gstInputs ++ propagatedBuildInputs;
+  nativeBuildInputs = [ pkg-config qmake qttools wrapQtAppsHook ];
+
+  preConfigure = ''
+    mkdir build
+    cd build
+  '';
+
+  qmakeFlags = [
+    "CONFIG+=StableBuild"
+    # Default install tries to copy Qt files into package
+    "CONFIG+=QGC_DISABLE_BUILD_SETUP"
+    # Tries to download x86_64-only prebuilt binaries
+    "DEFINES+=DISABLE_AIRMAP"
+    "../qgroundcontrol.pro"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cd ..
+
+    mkdir -p $out/share/applications
+    sed 's/Exec=.*$/Exec=QGroundControl/g' --in-place deploy/qgroundcontrol.desktop
+    cp -v deploy/qgroundcontrol.desktop $out/share/applications
+
+    mkdir -p $out/bin
+    cp -v build/staging/QGroundControl "$out/bin/"
+
+    mkdir -p $out/share/qgroundcontrol
+    cp -rv resources/ $out/share/qgroundcontrol
+
+    mkdir -p $out/share/pixmaps
+    cp -v resources/icons/qgroundcontrol.png $out/share/pixmaps
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  # TODO: package mavlink so we can build from a normal source tarball
+  src = fetchFromGitHub {
+    owner = "mavlink";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-2Bc4uC/2e+PTsvFZ4RjnTzkOiBO9vsYHeLPkcwpDRrg=";
+    fetchSubmodules = true;
+  };
+
+  meta = with lib; {
+    description = "Provides full ground station support and configuration for the PX4 and APM Flight Stacks";
+    homepage = "http://qgroundcontrol.com/";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ lopsided98 pandapip1 ];
+    mainProgram = "QGroundControl";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4ca15f6c5db..00b0bd079710 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32787,7 +32787,7 @@ with pkgs;
 
   wrapQemuBinfmtP = callPackage ../applications/virtualization/qemu/binfmt-p-wrapper.nix { };
 
-  qgroundcontrol = libsForQt5.callPackage ../applications/science/robotics/qgroundcontrol { };
+  qgroundcontrol = libsForQt5.callPackage ../by-name/qg/qgroundcontrol/package.nix { };
 
   qjackctl = libsForQt5.callPackage ../applications/audio/qjackctl { };
 
