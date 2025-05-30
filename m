From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/74] qgroundcontrol: 4.4.5 -> 5.0.2
Date: Fri, 30 May 2025 06:59:21 +0000
Message-ID: <412266.patch.e7c39cff52ff@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/e7c39cff52ffbcc37ea513f1f52de42ca513ec32
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qgroundcontrol/disable-bad-message.patch  |  41 +++----
 pkgs/by-name/qg/qgroundcontrol/package.nix    | 111 +++++++++++-------
 2 files changed, 82 insertions(+), 70 deletions(-)

diff --git a/pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch b/pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch
index 31ed17c43bc6..f0b2e4ae06c0 100644
--- a/pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch
@@ -1,29 +1,20 @@
 diff --git a/src/QGCApplication.cc b/src/QGCApplication.cc
-index 7992ed00d..a9e0f0ba7 100644
+index dec93db903c..2d36f710cb0 100644
 --- a/src/QGCApplication.cc
 +++ b/src/QGCApplication.cc
-@@ -207,24 +207,6 @@ QGCApplication::QGCApplication(int &argc, char* argv[], bool unitTesting)
-                     "sudo apt-get remove modemmanager</pre>").arg(qgcApp()->applicationName())));
-             return;
-         }
--        // Determine if we have the correct permissions to access USB serial devices
--        QFile permFile("/etc/group");
--        if(permFile.open(QIODevice::ReadOnly)) {
--            while(!permFile.atEnd()) {
--                QString line = permFile.readLine();
--                if (line.contains("dialout") && !line.contains(getenv("USER"))) {
--                    permFile.close();
--                    _exitWithError(QString(
--                        tr("The current user does not have the correct permissions to access serial devices. "
--                           "You should also remove modemmanager since it also interferes.<br/><br/>"
--                           "If you are using Ubuntu, execute the following commands to fix these issues:<br/>"
--                           "<pre>sudo usermod -a -G dialout $USER<br/>"
--                           "sudo apt-get remove modemmanager</pre>")));
--                    return;
--                }
--            }
--            permFile.close();
--        }
+@@ -366,6 +366,7 @@ void QGCApplication::_initForNormalAppBoot()
+     #ifdef Q_OS_LINUX
+     #ifndef Q_OS_ANDROID
+     #ifndef QGC_NO_SERIAL_LINK
++    #ifndef QGC_DISABLE_ETC_GROUP_CHECKS
+         if (!_runningUnitTests) {
+             // Determine if we have the correct permissions to access USB serial devices
+             QFile permFile("/etc/group");
+@@ -389,6 +390,7 @@ void QGCApplication::_initForNormalAppBoot()
+     #endif
+     #endif
+     #endif
++    #endif
  
-         // Always set style to default, this way QT_QUICK_CONTROLS_STYLE environment variable doesn't cause random changes in ui
-         QQuickStyle::setStyle("Default");
+     // Now that main window is up check for lost log files
+     MAVLinkProtocol::instance()->checkForLostLogFiles();
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 8f067a131009..07cf80c9f9e3 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -2,74 +2,99 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cmake,
+  cpm-cmake,
+  geographiclib,
+  ulog-cpp,
+  ninja,
   SDL2,
-  libsForQt5,
   gst_all_1,
   wayland,
   pkg-config,
   nix-update-script,
+  qt6,
 }:
 
-stdenv.mkDerivation rec {
+# TODO:
+#  * Upstream patch
+stdenv.mkDerivation (finalAttrs: {
   pname = "qgroundcontrol";
-  version = "4.4.5";
+  version = "5.1.5";
 
-  propagatedBuildInputs = with libsForQt5; [
+  src = fetchFromGitHub {
+    owner = "mavlink";
+    repo = "qgroundcontrol";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-dKIVxr+9UsGb8MHC7C04SThw9kiIsqYkSxO6kw0BF+0=";
+  };
+
+  patches = [
+    ./disable-bad-message.patch
+  ];
+
+  # Unvendor CPM
+  postPatch = ''
+    rm cmake/modules/CPM.cmake
+    ln -s ${cpm-cmake}/share/cpm/CPM.cmake cmake/modules/CPM.cmake
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ] ++ (with qt6; [
+    qttools
+    wrapQtAppsHook
+  ]);
+
+  propagatedBuildInputs = with qt6; [
     qtbase
     qtcharts
     qtlocation
     qtserialport
     qtsvg
-    qtquickcontrols2
-    qtgraphicaleffects
     qtspeech
-    qtx11extras
+    qtsensors
+    qt5compat
   ];
 
   gstInputs = with gst_all_1; [
     gstreamer
     gst-plugins-base
-    (gst-plugins-good.override { qt5Support = true; })
+    (gst-plugins-good.override { qt6Support = true; })
     gst-plugins-bad
     gst-libav
     wayland
   ];
 
-  buildInputs = [ SDL2 ] ++ gstInputs ++ propagatedBuildInputs;
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ (with libsForQt5; [
-    qmake
-    qttools
-    wrapQtAppsHook
-  ]);
+  buildInputs = [
+    SDL2
+    geographiclib
+    ulog-cpp
+  ] ++ finalAttrs.gstInputs ++ finalAttrs.propagatedBuildInputs;
 
-  preConfigure = ''
-    mkdir build
-    cd build
-  '';
-
-  qmakeFlags = [
-    "CONFIG+=StableBuild"
+  cmakeFlags = [
+    "-DQGC_BUILD_STABLE=ON"
+    # Override maximum version to always accept the packaged qr6
+    "-DQGC_QT_MAXIMUM_VERSION=${qt6.qtbase.version}"
     # Default install tries to copy Qt files into package
-    "CONFIG+=QGC_DISABLE_BUILD_SETUP"
+    "-DQGC_DISABLE_BUILD_SETUP=ON"
+    # Disables an /etc/group check that has false positives on nixos
+    "-DQGC_DISABLE_ETC_GROUP_CHECKS=ON"
     # Tries to download x86_64-only prebuilt binaries
-    "DEFINES+=DISABLE_AIRMAP"
-    "../qgroundcontrol.pro"
+    "-DDISABLE_AIRMAP=ON"
   ];
 
   installPhase = ''
     runHook preInstall
 
-    cd ..
-
     mkdir -p $out/share/applications
-    sed 's/Exec=.*$/Exec=QGroundControl/g' --in-place deploy/qgroundcontrol.desktop
+    sed 's/Exec=.*/Exec=QGroundControl/' --in-place deploy/qgroundcontrol.desktop
     cp -v deploy/qgroundcontrol.desktop $out/share/applications
 
     mkdir -p $out/bin
-    cp -v build/staging/QGroundControl "$out/bin/"
+    cp -v bin/QGroundControl $out/bin/
 
     mkdir -p $out/share/qgroundcontrol
     cp -rv resources/ $out/share/qgroundcontrol
@@ -83,21 +108,17 @@ stdenv.mkDerivation rec {
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
 
-  # TODO: package mavlink so we can build from a normal source tarball
-  src = fetchFromGitHub {
-    owner = "mavlink";
-    repo = "qgroundcontrol";
-    tag = "v${version}";
-    hash = "sha256-wjrfwE97J+UzBPIARQ6cPadN6xIdqR8i+ZKbtiDproM=";
-    fetchSubmodules = true;
+  # Plain nix-update doesn't treat "-dev" as a prerelease marker, so it
+  # happily "upgrades" past real releases to QGC's unreleased dev-branch
+  # snapshot tags (e.g. v5.2.0-dev, which has no GitHub Release at all) -
+  # restrict to clean vX.Y.Z tags only.
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
+    ];
   };
 
-  patches = [
-    ./disable-bad-message.patch
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Provides full ground station support and configuration for the PX4 and APM Flight Stacks";
     homepage = "https://qgroundcontrol.com/";
@@ -110,4 +131,4 @@ stdenv.mkDerivation rec {
     ];
     mainProgram = "QGroundControl";
   };
-}
+})
