From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] epsonscan2: move to pkgs/by-name
Date: Sat, 23 Nov 2024 03:44:13 +0000
Message-ID: <358303.patch.3bc7ec7f8d79@nixpkgs.nixlore.dev>
In-Reply-To: <358303@nixpkgs.nixlore.dev>
References: <358303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358303/commits/3bc7ec7f8d79bf9ad99bdaebe592ff7153df9ad9
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epsonscan2/build.patch   |  91 +++++++++++
 pkgs/by-name/ep/epsonscan2/package.nix   | 183 +++++++++++++++++++++++
 pkgs/misc/drivers/epsonscan2/build.patch |  91 -----------
 pkgs/misc/drivers/epsonscan2/default.nix | 183 -----------------------
 pkgs/top-level/all-packages.nix          |   4 +-
 5 files changed, 277 insertions(+), 275 deletions(-)
 create mode 100644 pkgs/by-name/ep/epsonscan2/build.patch
 create mode 100644 pkgs/by-name/ep/epsonscan2/package.nix
 delete mode 100644 pkgs/misc/drivers/epsonscan2/build.patch
 delete mode 100644 pkgs/misc/drivers/epsonscan2/default.nix

diff --git a/pkgs/by-name/ep/epsonscan2/build.patch b/pkgs/by-name/ep/epsonscan2/build.patch
new file mode 100644
index 000000000000..6a916511b84a
--- /dev/null
+++ b/pkgs/by-name/ep/epsonscan2/build.patch
@@ -0,0 +1,91 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a9daee7..7c6da08 100755
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -17,7 +17,6 @@
+ #  CMakeLists.txt -- template and derived ESC/I ESC/I-2 protocol commands
+ 
+ project (epsonscan2)
+-set (CMAKE_INSTALL_PREFIX "/usr")
+ cmake_minimum_required (VERSION 2.8.12.2)
+ 
+ include(GNUInstallDirs)
+@@ -86,7 +85,6 @@ set(COMMON_ETC_PATH ${CMAKE_INSTALL_FULL_SYSCONFDIR})
+ set(EPSON_WORK_PATH /tmp/epsonWork/)
+ set(EPSON_SETTINGS_PATH $ENV{HOME}/.epsonscan2/)
+ 
+-SET (CMAKE_INSTALL_PREFIX /usr)
+ set(EPSON_INSTALL_PATH ${CMAKE_INSTALL_FULL_LIBDIR}/epsonscan2/)
+ set(COMMON_SHARE_PATH ${CMAKE_INSTALL_FULL_DATAROOTDIR})
+ 
+@@ -113,8 +111,8 @@ add_subdirectory(src)
+ 
+ install(DIRECTORY Resources DESTINATION ${EPSON_INSTALL_ROOT}${EPSON_INSTALL_PATH})
+ 
+-install(FILES epsonscan2.rules DESTINATION ${EPSON_INSTALL_ROOT}/lib/udev/rules.d/ RENAME 60-epsonscan2.rules)
+-install(FILES epsonscan2 DESTINATION ${EPSON_INSTALL_ROOT}/etc/sane.d/dll.d)
++install(FILES epsonscan2.rules DESTINATION ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_PREFIX}/lib/udev/rules.d/ RENAME 60-epsonscan2.rules)
++install(FILES epsonscan2 DESTINATION ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_PREFIX}/etc/sane.d/dll.d)
+ install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E make_directory ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_LIBDIR}/sane/)")
+ install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink ../epsonscan2/libsane-epsonscan2.so ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_LIBDIR}/sane/libsane-epsonscan2.so.1)")
+ install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink ../epsonscan2/libsane-epsonscan2.so ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_LIBDIR}/sane/libsane-epsonscan2.so.1.0.0)")
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index c884d83..5ddff0c 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -26,7 +26,9 @@ add_subdirectory(ES2Command/Linux)
+ add_subdirectory(ES2FileFormat/Linux)
+ add_subdirectory(Controller)
+ add_subdirectory(SaneWrapper/Linux)
++if (NOT DEFINED NO_GUI)
+ add_subdirectory(Standalone)
+ add_subdirectory(DetectAlert)
++endif ()
+ add_subdirectory(ScanSDK)
+ 
+diff --git a/src/Controller/Src/Filter/GetOrientation.cpp b/src/Controller/Src/Filter/GetOrientation.cpp
+index 387561e..15448ad 100644
+--- a/src/Controller/Src/Filter/GetOrientation.cpp
++++ b/src/Controller/Src/Filter/GetOrientation.cpp
+@@ -12,14 +12,7 @@ namespace epsonscan
+ 
+ static std::string GetExecPath()
+ {
+-#ifdef AKBMODE
+-    std::string strDst = "/usr/libexec/";
+-    strDst = strDst + DRIVER_NAME;
+-    strDst = strDst + "-ocr/ocr-engine-getrotate";
+-    return strDst.c_str() ;
+-#else
+-    return "/usr/libexec/epsonscan2-ocr/ocr-engine-getrotate" ;
+-#endif
++    return "@OCR_ENGINE_GETROTATE@";
+ }
+ static const int kMaxBuf = 256;
+ 
+diff --git a/src/Controller/Src/Scanner/Engine.cpp b/src/Controller/Src/Scanner/Engine.cpp
+index 9489d4b..670bad9 100644
+--- a/src/Controller/Src/Scanner/Engine.cpp
++++ b/src/Controller/Src/Scanner/Engine.cpp
+@@ -263,8 +263,8 @@ SDIError Engine::Open()
+ 	//kill es2netif
+ 	//kill es2intif
+ 
+-	system("killall -9 -q es2netif > /dev/null");
+-	system("killall -9 -q es2intif > /dev/null");
++	system("@KILLALL@ -9 -q es2netif > /dev/null");
++	system("@KILLALL@ -9 -q es2intif > /dev/null");
+ 
+ 	if (engine_) {
+ 		return ExchangeError(engine_->Open());
+diff --git a/src/Standalone/CMakeLists.txt b/src/Standalone/CMakeLists.txt
+index eff3dd3..c2b3803 100644
+--- a/src/Standalone/CMakeLists.txt
++++ b/src/Standalone/CMakeLists.txt
+@@ -167,5 +167,5 @@ target_link_libraries(es2standalone ${QT_LIBRARIES}
+ )
+ 
+ QT5_USE_MODULES(es2standalone Widgets)
+-install(TARGETS es2standalone DESTINATION "${EPSON_INSTALL_ROOT}/usr/bin")
++install(TARGETS es2standalone DESTINATION "${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_BINDIR}")
+ 
diff --git a/pkgs/by-name/ep/epsonscan2/package.nix b/pkgs/by-name/ep/epsonscan2/package.nix
new file mode 100644
index 000000000000..a13f4da4daec
--- /dev/null
+++ b/pkgs/by-name/ep/epsonscan2/package.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  boost,
+  cmake,
+  copyDesktopItems,
+  imagemagick,
+  fetchpatch,
+  fetchzip,
+  killall,
+  libjpeg,
+  libpng,
+  libtiff,
+  libtool,
+  libusb1,
+  makeDesktopItem,
+  qtbase,
+  wrapQtAppsHook,
+
+  withGui ? true,
+  withNonFreePlugins ? false,
+}:
+
+let
+  pname = "epsonscan2";
+  description = "Epson Scan 2 scanner driver for many modern Epson scanners and multifunction printers";
+  version = "6.7.63.0";
+
+  system = stdenv.hostPlatform.system;
+
+  src = fetchzip {
+    url = "https://download3.ebz.epson.net/dsc/f/03/00/15/17/69/0ef02802c476a6564f13cac929859c394f40326a/epsonscan2-6.7.63.0-1.src.tar.gz";
+    hash = "sha256-ZLnbIk0I7g6ext5anPD+/lD4qNlk6f2fL0xdIWLcfbY=";
+  };
+  bundle =
+    {
+      "i686-linux" = fetchzip {
+        name = "${pname}-bundle";
+        url = "https://download3.ebz.epson.net/dsc/f/03/00/15/17/67/ceae6a02aaa81cb61012899987fbb5ab891b6ab2/epsonscan2-bundle-6.7.63.0.i686.deb.tar.gz";
+        hash = "sha256-h9beAzNdjOhTlZqW0rJbSQXGOpvFRGvTcWw0ZtOqiYY=";
+      };
+
+      "x86_64-linux" = fetchzip {
+        name = "${pname}-bundle";
+        url = "https://download3.ebz.epson.net/dsc/f/03/00/15/17/68/050e5a55ed90f4efb4ca3bdd34e5797b149443ca/epsonscan2-bundle-6.7.63.0.x86_64.deb.tar.gz";
+        hash = "sha256-+S17FfS2h4zZCvE6W+yZvdJb6+OWYTt0ZWCA+pe1NZc=";
+      };
+    }
+    ."${system}" or (throw "Unsupported system: ${system}");
+
+in
+stdenv.mkDerivation {
+  inherit pname src version;
+
+  patches = [
+    ./build.patch
+    (fetchpatch {
+      url = "https://github.com/flathub/net.epson.epsonscan2/raw/master/patches/epsonscan2-crash.patch";
+      hash = "sha256-srMxlFfnZuJ3ed5veFcJIiZuW27F/3xOS0yr4ywn4FI=";
+    })
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/flathub/net.epson.epsonscan2/master/patches/epsonscan2-oob-container.patch";
+      hash = "sha256-FhXZT0bIBYwdFow2USRJl8Q7j2eqpq98Hh0lHFQlUQY=";
+    })
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/flathub/net.epson.epsonscan2/master/patches/epsonscan2-xdg-open.patch";
+      hash = "sha256-4ih3vZjPwWiiAxKfpLIwbbsk1K2oXSuxGbT5PVwfUsc=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace src/Controller/Src/Scanner/Engine.cpp \
+      --replace '@KILLALL@' ${killall}/bin/killall
+
+    substituteInPlace src/Controller/Src/Filter/GetOrientation.cpp \
+      --replace '@OCR_ENGINE_GETROTATE@' $out/libexec/epsonscan2-ocr/ocr-engine-getrotate
+  '';
+
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ lib.optionals withGui [
+      imagemagick # to make icons
+      wrapQtAppsHook
+    ]
+    ++ lib.optionals withNonFreePlugins [
+      autoPatchelfHook
+    ];
+
+  buildInputs =
+    [
+      boost
+      libjpeg
+      libpng
+      libtiff
+      libusb1
+    ]
+    ++ lib.optionals withGui [
+      copyDesktopItems
+      qtbase
+    ]
+    ++ lib.optionals withNonFreePlugins [
+      libtool.lib
+    ];
+
+  cmakeFlags =
+    [
+      # The non-free (Debian) packages uses this directory structure so do the same when compiling
+      # from source so we can easily merge them.
+      "-DCMAKE_INSTALL_LIBDIR=lib/${system}-gnu"
+    ]
+    ++ lib.optionals (!withGui) [
+      "-DNO_GUI=ON"
+    ];
+
+  postInstall =
+    ''
+      # But when we put all the libraries in lib/${system}-gnu, then SANE can't find the
+      # required libraries so create a symlink to where it expects them to be.
+      mkdir -p $out/lib/sane
+      for file in $out/lib/${system}-gnu/sane/*.so.*; do
+        ln -s $file $out/lib/sane/
+      done
+    ''
+    + lib.optionalString withGui ''
+      # The icon file extension is .ico but it's actually a png!
+      mkdir -p $out/share/icons/hicolor/{48x48,128x128}/apps
+      convert $src/Resources/Icons/escan2_app.ico -resize 48x48 $out/share/icons/hicolor/48x48/apps/epsonscan2.png
+      convert $src/Resources/Icons/escan2_app.ico -resize 128x128 $out/share/icons/hicolor/128x128/apps/epsonscan2.png
+    ''
+    + lib.optionalString withNonFreePlugins ''
+      ar xf ${bundle}/plugins/epsonscan2-non-free-plugin_*.deb
+      tar Jxf data.tar.xz
+      cp -r usr/* $out
+    '';
+
+  desktopItems = lib.optionals withGui [
+    (makeDesktopItem {
+      name = pname;
+      exec = "epsonscan2";
+      icon = "epsonscan2";
+      desktopName = "Epson Scan 2";
+      genericName = "Epson Scan 2";
+      comment = description;
+      categories = [
+        "Graphics"
+        "Scanning"
+      ];
+    })
+  ];
+
+  meta = {
+    inherit description;
+    mainProgram = "epsonscan2";
+    longDescription = ''
+      Epson Scan 2 scanner driver including optional non-free plugins such as OCR and network
+      scanning.
+
+      To use the SANE backend:
+      <literal>
+      hardware.sane.extraBackends = [ pkgs.epsonscan2 ];
+      </literal>
+
+      Overrides can be used to customise this package. For example, to enable non-free plugins and
+      disable the Epson GUI:
+      <literal>
+      pkgs.epsonscan2.override { withNonFreePlugins = true; withGui = false; }
+      </literal>
+    '';
+    homepage = "https://support.epson.net/linux/en/epsonscan2.php";
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance =
+      with lib.sourceTypes;
+      [ fromSource ] ++ lib.optionals withNonFreePlugins [ binaryNativeCode ];
+    license = with lib.licenses; if withNonFreePlugins then unfree else lgpl21Plus;
+    maintainers = with lib.maintainers; [ james-atkins ];
+  };
+}
diff --git a/pkgs/misc/drivers/epsonscan2/build.patch b/pkgs/misc/drivers/epsonscan2/build.patch
deleted file mode 100644
index 6a916511b84a..000000000000
--- a/pkgs/misc/drivers/epsonscan2/build.patch
+++ /dev/null
@@ -1,91 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a9daee7..7c6da08 100755
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -17,7 +17,6 @@
- #  CMakeLists.txt -- template and derived ESC/I ESC/I-2 protocol commands
- 
- project (epsonscan2)
--set (CMAKE_INSTALL_PREFIX "/usr")
- cmake_minimum_required (VERSION 2.8.12.2)
- 
- include(GNUInstallDirs)
-@@ -86,7 +85,6 @@ set(COMMON_ETC_PATH ${CMAKE_INSTALL_FULL_SYSCONFDIR})
- set(EPSON_WORK_PATH /tmp/epsonWork/)
- set(EPSON_SETTINGS_PATH $ENV{HOME}/.epsonscan2/)
- 
--SET (CMAKE_INSTALL_PREFIX /usr)
- set(EPSON_INSTALL_PATH ${CMAKE_INSTALL_FULL_LIBDIR}/epsonscan2/)
- set(COMMON_SHARE_PATH ${CMAKE_INSTALL_FULL_DATAROOTDIR})
- 
-@@ -113,8 +111,8 @@ add_subdirectory(src)
- 
- install(DIRECTORY Resources DESTINATION ${EPSON_INSTALL_ROOT}${EPSON_INSTALL_PATH})
- 
--install(FILES epsonscan2.rules DESTINATION ${EPSON_INSTALL_ROOT}/lib/udev/rules.d/ RENAME 60-epsonscan2.rules)
--install(FILES epsonscan2 DESTINATION ${EPSON_INSTALL_ROOT}/etc/sane.d/dll.d)
-+install(FILES epsonscan2.rules DESTINATION ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_PREFIX}/lib/udev/rules.d/ RENAME 60-epsonscan2.rules)
-+install(FILES epsonscan2 DESTINATION ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_PREFIX}/etc/sane.d/dll.d)
- install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E make_directory ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_LIBDIR}/sane/)")
- install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink ../epsonscan2/libsane-epsonscan2.so ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_LIBDIR}/sane/libsane-epsonscan2.so.1)")
- install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink ../epsonscan2/libsane-epsonscan2.so ${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_LIBDIR}/sane/libsane-epsonscan2.so.1.0.0)")
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index c884d83..5ddff0c 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -26,7 +26,9 @@ add_subdirectory(ES2Command/Linux)
- add_subdirectory(ES2FileFormat/Linux)
- add_subdirectory(Controller)
- add_subdirectory(SaneWrapper/Linux)
-+if (NOT DEFINED NO_GUI)
- add_subdirectory(Standalone)
- add_subdirectory(DetectAlert)
-+endif ()
- add_subdirectory(ScanSDK)
- 
-diff --git a/src/Controller/Src/Filter/GetOrientation.cpp b/src/Controller/Src/Filter/GetOrientation.cpp
-index 387561e..15448ad 100644
---- a/src/Controller/Src/Filter/GetOrientation.cpp
-+++ b/src/Controller/Src/Filter/GetOrientation.cpp
-@@ -12,14 +12,7 @@ namespace epsonscan
- 
- static std::string GetExecPath()
- {
--#ifdef AKBMODE
--    std::string strDst = "/usr/libexec/";
--    strDst = strDst + DRIVER_NAME;
--    strDst = strDst + "-ocr/ocr-engine-getrotate";
--    return strDst.c_str() ;
--#else
--    return "/usr/libexec/epsonscan2-ocr/ocr-engine-getrotate" ;
--#endif
-+    return "@OCR_ENGINE_GETROTATE@";
- }
- static const int kMaxBuf = 256;
- 
-diff --git a/src/Controller/Src/Scanner/Engine.cpp b/src/Controller/Src/Scanner/Engine.cpp
-index 9489d4b..670bad9 100644
---- a/src/Controller/Src/Scanner/Engine.cpp
-+++ b/src/Controller/Src/Scanner/Engine.cpp
-@@ -263,8 +263,8 @@ SDIError Engine::Open()
- 	//kill es2netif
- 	//kill es2intif
- 
--	system("killall -9 -q es2netif > /dev/null");
--	system("killall -9 -q es2intif > /dev/null");
-+	system("@KILLALL@ -9 -q es2netif > /dev/null");
-+	system("@KILLALL@ -9 -q es2intif > /dev/null");
- 
- 	if (engine_) {
- 		return ExchangeError(engine_->Open());
-diff --git a/src/Standalone/CMakeLists.txt b/src/Standalone/CMakeLists.txt
-index eff3dd3..c2b3803 100644
---- a/src/Standalone/CMakeLists.txt
-+++ b/src/Standalone/CMakeLists.txt
-@@ -167,5 +167,5 @@ target_link_libraries(es2standalone ${QT_LIBRARIES}
- )
- 
- QT5_USE_MODULES(es2standalone Widgets)
--install(TARGETS es2standalone DESTINATION "${EPSON_INSTALL_ROOT}/usr/bin")
-+install(TARGETS es2standalone DESTINATION "${EPSON_INSTALL_ROOT}${CMAKE_INSTALL_FULL_BINDIR}")
- 
diff --git a/pkgs/misc/drivers/epsonscan2/default.nix b/pkgs/misc/drivers/epsonscan2/default.nix
deleted file mode 100644
index a13f4da4daec..000000000000
--- a/pkgs/misc/drivers/epsonscan2/default.nix
+++ /dev/null
@@ -1,183 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoPatchelfHook,
-  boost,
-  cmake,
-  copyDesktopItems,
-  imagemagick,
-  fetchpatch,
-  fetchzip,
-  killall,
-  libjpeg,
-  libpng,
-  libtiff,
-  libtool,
-  libusb1,
-  makeDesktopItem,
-  qtbase,
-  wrapQtAppsHook,
-
-  withGui ? true,
-  withNonFreePlugins ? false,
-}:
-
-let
-  pname = "epsonscan2";
-  description = "Epson Scan 2 scanner driver for many modern Epson scanners and multifunction printers";
-  version = "6.7.63.0";
-
-  system = stdenv.hostPlatform.system;
-
-  src = fetchzip {
-    url = "https://download3.ebz.epson.net/dsc/f/03/00/15/17/69/0ef02802c476a6564f13cac929859c394f40326a/epsonscan2-6.7.63.0-1.src.tar.gz";
-    hash = "sha256-ZLnbIk0I7g6ext5anPD+/lD4qNlk6f2fL0xdIWLcfbY=";
-  };
-  bundle =
-    {
-      "i686-linux" = fetchzip {
-        name = "${pname}-bundle";
-        url = "https://download3.ebz.epson.net/dsc/f/03/00/15/17/67/ceae6a02aaa81cb61012899987fbb5ab891b6ab2/epsonscan2-bundle-6.7.63.0.i686.deb.tar.gz";
-        hash = "sha256-h9beAzNdjOhTlZqW0rJbSQXGOpvFRGvTcWw0ZtOqiYY=";
-      };
-
-      "x86_64-linux" = fetchzip {
-        name = "${pname}-bundle";
-        url = "https://download3.ebz.epson.net/dsc/f/03/00/15/17/68/050e5a55ed90f4efb4ca3bdd34e5797b149443ca/epsonscan2-bundle-6.7.63.0.x86_64.deb.tar.gz";
-        hash = "sha256-+S17FfS2h4zZCvE6W+yZvdJb6+OWYTt0ZWCA+pe1NZc=";
-      };
-    }
-    ."${system}" or (throw "Unsupported system: ${system}");
-
-in
-stdenv.mkDerivation {
-  inherit pname src version;
-
-  patches = [
-    ./build.patch
-    (fetchpatch {
-      url = "https://github.com/flathub/net.epson.epsonscan2/raw/master/patches/epsonscan2-crash.patch";
-      hash = "sha256-srMxlFfnZuJ3ed5veFcJIiZuW27F/3xOS0yr4ywn4FI=";
-    })
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/flathub/net.epson.epsonscan2/master/patches/epsonscan2-oob-container.patch";
-      hash = "sha256-FhXZT0bIBYwdFow2USRJl8Q7j2eqpq98Hh0lHFQlUQY=";
-    })
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/flathub/net.epson.epsonscan2/master/patches/epsonscan2-xdg-open.patch";
-      hash = "sha256-4ih3vZjPwWiiAxKfpLIwbbsk1K2oXSuxGbT5PVwfUsc=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace src/Controller/Src/Scanner/Engine.cpp \
-      --replace '@KILLALL@' ${killall}/bin/killall
-
-    substituteInPlace src/Controller/Src/Filter/GetOrientation.cpp \
-      --replace '@OCR_ENGINE_GETROTATE@' $out/libexec/epsonscan2-ocr/ocr-engine-getrotate
-  '';
-
-  nativeBuildInputs =
-    [
-      cmake
-    ]
-    ++ lib.optionals withGui [
-      imagemagick # to make icons
-      wrapQtAppsHook
-    ]
-    ++ lib.optionals withNonFreePlugins [
-      autoPatchelfHook
-    ];
-
-  buildInputs =
-    [
-      boost
-      libjpeg
-      libpng
-      libtiff
-      libusb1
-    ]
-    ++ lib.optionals withGui [
-      copyDesktopItems
-      qtbase
-    ]
-    ++ lib.optionals withNonFreePlugins [
-      libtool.lib
-    ];
-
-  cmakeFlags =
-    [
-      # The non-free (Debian) packages uses this directory structure so do the same when compiling
-      # from source so we can easily merge them.
-      "-DCMAKE_INSTALL_LIBDIR=lib/${system}-gnu"
-    ]
-    ++ lib.optionals (!withGui) [
-      "-DNO_GUI=ON"
-    ];
-
-  postInstall =
-    ''
-      # But when we put all the libraries in lib/${system}-gnu, then SANE can't find the
-      # required libraries so create a symlink to where it expects them to be.
-      mkdir -p $out/lib/sane
-      for file in $out/lib/${system}-gnu/sane/*.so.*; do
-        ln -s $file $out/lib/sane/
-      done
-    ''
-    + lib.optionalString withGui ''
-      # The icon file extension is .ico but it's actually a png!
-      mkdir -p $out/share/icons/hicolor/{48x48,128x128}/apps
-      convert $src/Resources/Icons/escan2_app.ico -resize 48x48 $out/share/icons/hicolor/48x48/apps/epsonscan2.png
-      convert $src/Resources/Icons/escan2_app.ico -resize 128x128 $out/share/icons/hicolor/128x128/apps/epsonscan2.png
-    ''
-    + lib.optionalString withNonFreePlugins ''
-      ar xf ${bundle}/plugins/epsonscan2-non-free-plugin_*.deb
-      tar Jxf data.tar.xz
-      cp -r usr/* $out
-    '';
-
-  desktopItems = lib.optionals withGui [
-    (makeDesktopItem {
-      name = pname;
-      exec = "epsonscan2";
-      icon = "epsonscan2";
-      desktopName = "Epson Scan 2";
-      genericName = "Epson Scan 2";
-      comment = description;
-      categories = [
-        "Graphics"
-        "Scanning"
-      ];
-    })
-  ];
-
-  meta = {
-    inherit description;
-    mainProgram = "epsonscan2";
-    longDescription = ''
-      Epson Scan 2 scanner driver including optional non-free plugins such as OCR and network
-      scanning.
-
-      To use the SANE backend:
-      <literal>
-      hardware.sane.extraBackends = [ pkgs.epsonscan2 ];
-      </literal>
-
-      Overrides can be used to customise this package. For example, to enable non-free plugins and
-      disable the Epson GUI:
-      <literal>
-      pkgs.epsonscan2.override { withNonFreePlugins = true; withGui = false; }
-      </literal>
-    '';
-    homepage = "https://support.epson.net/linux/en/epsonscan2.php";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    sourceProvenance =
-      with lib.sourceTypes;
-      [ fromSource ] ++ lib.optionals withNonFreePlugins [ binaryNativeCode ];
-    license = with lib.licenses; if withNonFreePlugins then unfree else lgpl21Plus;
-    maintainers = with lib.maintainers; [ james-atkins ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3c331d76a5f..30b8334a6c91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17951,7 +17951,9 @@ with pkgs;
 
   cups-pk-helper = callPackage ../misc/cups/cups-pk-helper.nix { };
 
-  epsonscan2 = pkgs.libsForQt5.callPackage ../misc/drivers/epsonscan2 { };
+  epsonscan2 = callPackage ../by-name/ep/epsonscan2/package.nix {
+    inherit (qt5) wrapQtAppsHook qtbase;
+  };
 
   foomatic-db-ppds-withNonfreeDb = callPackage ../by-name/fo/foomatic-db-ppds/package.nix { withNonfreeDb = true; };
 
