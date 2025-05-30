From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/74] qgroundcontrol: fix install phase
Date: Fri, 30 May 2025 06:59:44 +0000
Message-ID: <412266.patch.332153aa57c8@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/332153aa57c8adbfa1b82134185b4696647c655d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the custom installPhase (which hardcoded a desktop file path
that doesn't exist in v5.0.2 anymore - it moved to
deploy/linux/org.mavlink.qgroundcontrol.desktop.in - among other
staleness) with QGC's own real cmake/Install.cmake, which already
installs the desktop file, AppStream metainfo and icon correctly.

That install script unconditionally does two things that don't make
sense under Nix: Qt's QML deploy script tries to vendor+RPATH-patch
Qt's own QML plugins into the install prefix (pointless - Qt is
already in the store and wrapQtAppsHook wires up QML search paths),
and the Linux branch unconditionally tries to build an AppImage,
file(DOWNLOAD)'ing x86_64-only prebuilt tools. no-appimage-in-install.patch
removes just those two install() calls, keeping the legitimate ones.

Also drops 4 cmakeFlags (QGC_BUILD_STABLE, QGC_DISABLE_BUILD_SETUP,
QGC_DISABLE_ETC_GROUP_CHECKS, DISABLE_AIRMAP) confirmed dead by
grepping the whole repo - none of them are read by any CMakeLists.txt
in v5.0.2 anymore.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../no-appimage-in-install.patch              | 27 ++++++++++++
 pkgs/by-name/qg/qgroundcontrol/package.nix    | 43 +++++++------------
 2 files changed, 42 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch b/pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch
new file mode 100644
index 000000000000..a44682b9b0e0
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/no-appimage-in-install.patch
@@ -0,0 +1,27 @@
+diff --git a/cmake/Install.cmake b/cmake/Install.cmake
+index 1111111..2222222 100644
+--- a/cmake/Install.cmake
++++ b/cmake/Install.cmake
+@@ -31,7 +31,9 @@
+     NO_UNSUPPORTED_PLATFORM_ERROR
+     DEPLOY_USER_QML_MODULES_ON_UNSUPPORTED_PLATFORM
+ )
+-install(SCRIPT ${deploy_script})
++if(NOT LINUX)
++    install(SCRIPT ${deploy_script})
++endif()
+ 
+ if(ANDROID)
+     # get_target_property(QGC_ANDROID_DEPLOY_FILE ${CMAKE_PROJECT_NAME} QT_ANDROID_DEPLOYMENT_SETTINGS_FILE)
+@@ -60,11 +62,6 @@
+         FILES ${CMAKE_BINARY_DIR}/metainfo/org.mavlink.qgroundcontrol.metainfo.xml
+         DESTINATION ${CMAKE_INSTALL_DATADIR}/metainfo/
+     )
+-    install(
+-        FILES ${CMAKE_SOURCE_DIR}/deploy/linux/AppRun
+-        DESTINATION ${CMAKE_BINARY_DIR}
+-    )
+-    install(SCRIPT "${CMAKE_SOURCE_DIR}/cmake/CreateAppImage.cmake")
+ elseif(WIN32)
+     install(CODE "set(CMAKE_PROJECT_NAME ${CMAKE_PROJECT_NAME})")
+     install(CODE "set(QGC_ORG_NAME ${QGC_ORG_NAME})")
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 05597039b828..7af73aabaaa6 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -103,6 +103,17 @@ stdenv.mkDerivation (finalAttrs: {
     # Qt6 is stricter about implicit char->integer promotion in arg()'s
     # overload set). TODO: Upstream.
     ./qbytearray-char-arg-overload.patch
+    # cmake/Install.cmake unconditionally does two things any plain `cmake
+    # --install .` on Linux would also hit, not just ours: (1) Qt's own QML
+    # deploy script tries to vendor-copy Qt's QML plugins into the install
+    # prefix and RPATH-patch them in place, which fails (and is pointless -
+    # Qt is already in the store and wrapQtAppsHook already wires up
+    # QML/plugin search paths); (2) the Linux branch unconditionally tries
+    # to build an AppImage, file(DOWNLOAD)'ing x86_64-only prebuilt tools.
+    # We don't want an AppImage anyway - nix distributes via the store, not
+    # bundled binaries. Keep the desktop/icon/metainfo install() rules,
+    # which are legitimate and correct.
+    ./no-appimage-in-install.patch
   ];
 
   # Never let a vendored copy of a dependency's sources (checked into QGC's
@@ -176,18 +187,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ finalAttrs.propagatedBuildInputs;
 
   cmakeFlags = [
-    # TODO: This needs rationale.
-    (lib.cmakeBool "QGC_BUILD_STABLE" true)
     # Override maximum version to always accept the packaged qt6
     (lib.cmakeFeature "QGC_QT_MAXIMUM_VERSION" qt6.qtbase.version)
-    # Default install tries to copy Qt files into package
-    # TODO: Confirm this is still the case
-    (lib.cmakeBool "QGC_DISABLE_BUILD_SETUP" true)
-    # Disables an /etc/group check that has false positives on nixos
-    (lib.cmakeBool "QGC_DISABLE_ETC_GROUP_CHECKS" true)
-    # Tries to download x86_64-only prebuilt binaries
-    # TODO: Confirm this is still the case
-    (lib.cmakeBool "DISABLE_AIRMAP" true)
     # Qt's AUTOGEN machinery tries to add_dependencies() on every directly
     # linked library for its timestamp-tracking target, which fails for any
     # of them that's a plain IMPORTED target (as find_package Config-mode
@@ -207,24 +208,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "QT_NO_PRIVATE_MODULE_WARNING" true)
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/applications
-    sed 's/Exec=.*/Exec=QGroundControl/' --in-place deploy/qgroundcontrol.desktop
-    cp -v deploy/qgroundcontrol.desktop $out/share/applications
-
-    mkdir -p $out/bin
-    cp -v bin/QGroundControl $out/bin/
-
-    mkdir -p $out/share/qgroundcontrol
-    cp -rv resources/ $out/share/qgroundcontrol
-
-    install -D resources/icons/qgroundcontrol.png -t $out/share/icons/hicolor/128x128/apps
-
-    runHook postInstall
-  '';
-
+  # The desktop file, AppStream metainfo and icon are installed by QGC's own
+  # cmake/Install.cmake (see no-appimage-in-install.patch); no custom
+  # installPhase needed. CMAKE_INSTALL_PREFIX is already $out via the
+  # standard cmake setup hook.
   postInstall = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
