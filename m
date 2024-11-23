From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bambu-studio: move to by-name
Date: Sat, 23 Nov 2024 19:56:40 +0000
Message-ID: <358556.patch.5bc63f4e8533@nixpkgs.nixlore.dev>
In-Reply-To: <358556@nixpkgs.nixlore.dev>
References: <358556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358556/commits/5bc63f4e85332cd1d2d244ed7b0086a6a372abe6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 498c93d3dc6cdabc68c14dc543ba80adb06c9f5b)
---
 .../misc/bambu-studio/default.nix             | 192 ------------------
 .../misc/bambu-studio/orca-slicer.nix         |  51 -----
 ...-CMakeLists-Link-against-webkit2gtk-.patch |  34 ----
 .../dont-link-opencv-world-bambu.patch        |  14 --
 .../patches/dont-link-opencv-world-orca.patch |  14 --
 pkgs/by-name/ba/bambu-studio/package.nix      | 192 ++++++++++++++++++
 ...-CMakeLists-Link-against-webkit2gtk-.patch |  34 ++++
 .../dont-link-opencv-world-bambu.patch        |  14 ++
 pkgs/by-name/or/orca-slicer/package.nix       |  50 +++++
 ...-CMakeLists-Link-against-webkit2gtk-.patch |  34 ++++
 .../patches/dont-link-opencv-world-orca.patch |  14 ++
 pkgs/top-level/all-packages.nix               |   4 -
 12 files changed, 338 insertions(+), 309 deletions(-)
 delete mode 100644 pkgs/applications/misc/bambu-studio/default.nix
 delete mode 100644 pkgs/applications/misc/bambu-studio/orca-slicer.nix
 delete mode 100644 pkgs/applications/misc/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
 delete mode 100644 pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-bambu.patch
 delete mode 100644 pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-orca.patch
 create mode 100644 pkgs/by-name/ba/bambu-studio/package.nix
 create mode 100644 pkgs/by-name/ba/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
 create mode 100644 pkgs/by-name/ba/bambu-studio/patches/dont-link-opencv-world-bambu.patch
 create mode 100644 pkgs/by-name/or/orca-slicer/package.nix
 create mode 100644 pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
 create mode 100644 pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
deleted file mode 100644
index d5aafeb2bb8f..000000000000
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ /dev/null
@@ -1,192 +0,0 @@
-{
-  stdenv,
-  lib,
-  binutils,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  wrapGAppsHook3,
-  boost180,
-  cereal,
-  cgal,
-  curl,
-  dbus,
-  eigen,
-  expat,
-  ffmpeg,
-  gcc-unwrapped,
-  glew,
-  glfw,
-  glib,
-  glib-networking,
-  gmp,
-  gst_all_1,
-  gtest,
-  gtk3,
-  hicolor-icon-theme,
-  ilmbase,
-  libpng,
-  mesa,
-  mpfr,
-  nlopt,
-  opencascade-occt_7_6,
-  openvdb,
-  opencv,
-  pcre,
-  systemd,
-  tbb_2021_11,
-  webkitgtk_4_0,
-  wxGTK31,
-  xorg,
-  withSystemd ? stdenv.hostPlatform.isLinux,
-}:
-let
-  wxGTK' =
-    (wxGTK31.override {
-      withCurl = true;
-      withPrivateFonts = true;
-      withWebKit = true;
-    }).overrideAttrs
-      (old: {
-        configureFlags = old.configureFlags ++ [
-          # Disable noisy debug dialogs
-          "--enable-debug=no"
-        ];
-      });
-in
-stdenv.mkDerivation rec {
-  pname = "bambu-studio";
-  version = "01.10.01.50";
-
-  src = fetchFromGitHub {
-    owner = "bambulab";
-    repo = "BambuStudio";
-    rev = "v${version}";
-    hash = "sha256-7mkrPl2CQSfc1lRjl1ilwxdYcK5iRU//QGKmdCicK30=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    binutils
-    boost180
-    cereal
-    cgal
-    curl
-    dbus
-    eigen
-    expat
-    ffmpeg
-    gcc-unwrapped
-    glew
-    glfw
-    glib
-    glib-networking
-    gmp
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
-    gtk3
-    hicolor-icon-theme
-    ilmbase
-    libpng
-    mesa.osmesa
-    mpfr
-    nlopt
-    opencascade-occt_7_6
-    openvdb
-    pcre
-    tbb_2021_11
-    webkitgtk_4_0
-    wxGTK'
-    xorg.libX11
-    opencv
-  ] ++ lib.optionals withSystemd [ systemd ] ++ checkInputs;
-
-  patches = [
-    # Fix for webkitgtk linking
-    ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
-    # Fix an issue with
-    ./patches/dont-link-opencv-world-bambu.patch
-  ];
-
-  doCheck = true;
-  checkInputs = [ gtest ];
-
-  separateDebugInfo = true;
-
-  # The build system uses custom logic - defined in
-  # cmake/modules/FindNLopt.cmake in the package source - for finding the nlopt
-  # library, which doesn't pick up the package in the nix store.  We
-  # additionally need to set the path via the NLOPT environment variable.
-  NLOPT = nlopt;
-
-  # Disable compiler warnings that clutter the build log.
-  # It seems to be a known issue for Eigen:
-  # http://eigen.tuxfamily.org/bz/show_bug.cgi?id=1221
-  NIX_CFLAGS_COMPILE = toString [
-    "-Wno-ignored-attributes"
-    "-I${opencv.out}/include/opencv4"
-  ];
-
-  # prusa-slicer uses dlopen on `libudev.so` at runtime
-  NIX_LDFLAGS = lib.optionalString withSystemd "-ludev";
-
-  # TODO: macOS
-  prePatch = ''
-    # Since version 2.5.0 of nlopt we need to link to libnlopt, as libnlopt_cxx
-    # now seems to be integrated into the main lib.
-    sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
-  '';
-
-  cmakeFlags = [
-    "-DSLIC3R_STATIC=0"
-    "-DSLIC3R_FHS=1"
-    "-DSLIC3R_GTK=3"
-
-    # Skips installing ffmpeg, since we BYO.
-    "-DFLATPAK=1"
-
-    # BambuStudio-specific
-    "-DBBL_RELEASE_TO_PUBLIC=1"
-    "-DBBL_INTERNAL_TESTING=0"
-    "-DDEP_WX_GTK3=ON"
-    "-DSLIC3R_BUILD_TESTS=0"
-    "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "$out/lib"
-
-      # Fixes intermittent crash
-      # The upstream setup links in glew statically
-      --prefix LD_PRELOAD : "${glew.out}/lib/libGLEW.so"
-    )
-  '';
-
-  # needed to prevent collisions between the LICENSE.txt files of
-  # bambu-studio and orca-slicer.
-  postInstall = ''
-    mv $out/LICENSE.txt $out/share/BambuStudio/LICENSE.txt
-    mv $out/README.md $out/share/BambuStudio/README.md
-  '';
-
-  meta = with lib; {
-    description = "PC Software for BambuLab's 3D printers";
-    homepage = "https://github.com/bambulab/BambuStudio";
-    changelog = "https://github.com/bambulab/BambuStudio/releases/tag/v${version}";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [
-      zhaofengli
-      dsluijk
-    ];
-    mainProgram = "bambu-studio";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/bambu-studio/orca-slicer.nix b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
deleted file mode 100644
index 7e5c1f48ccd4..000000000000
--- a/pkgs/applications/misc/bambu-studio/orca-slicer.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  bambu-studio,
-}:
-bambu-studio.overrideAttrs (
-  finalAttrs: previousAttrs: {
-    version = "2.2.0";
-    pname = "orca-slicer";
-
-    src = fetchFromGitHub {
-      owner = "SoftFever";
-      repo = "OrcaSlicer";
-      rev = "v${finalAttrs.version}";
-      hash = "sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=";
-    };
-
-    patches = [
-      # Fix for webkitgtk linking
-      ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
-
-      ./patches/dont-link-opencv-world-orca.patch
-    ];
-
-    preFixup = ''
-      gappsWrapperArgs+=(
-        # Fixes blackscreen dialogs
-        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
-      )
-    '';
-
-    # needed to prevent collisions between the LICENSE.txt files of
-    # bambu-studio and orca-slicer.
-    postInstall = ''
-      mv $out/LICENSE.txt $out/share/OrcaSlicer/LICENSE.txt
-    '';
-
-    meta = with lib; {
-      description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
-      homepage = "https://github.com/SoftFever/OrcaSlicer";
-      license = licenses.agpl3Only;
-      maintainers = with maintainers; [
-        zhaofengli
-        ovlach
-        pinpox
-      ];
-      mainProgram = "orca-slicer";
-      platforms = platforms.linux;
-    };
-  }
-)
diff --git a/pkgs/applications/misc/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch b/pkgs/applications/misc/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
deleted file mode 100644
index 15f1bf8f0b59..000000000000
--- a/pkgs/applications/misc/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 7eed499898226222a949a792e0400ec10db4a1c9 Mon Sep 17 00:00:00 2001
-From: Zhaofeng Li <hello@zhaofeng.li>
-Date: Tue, 22 Nov 2022 13:00:39 -0700
-Subject: [PATCH] [not for upstream] CMakeLists: Link against webkit2gtk in
- libslic3r_gui
-
-WebView.cpp uses symbols from webkitgtk directly. Upstream setup
-links wxGTK statically so webkitgtk is already pulled in.
-
-> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: slic3r/liblibslic3r_gui.a(WebView.cpp.o): undefined reference to symbol 'webkit_web_view_run_javascript_finish'
-> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: /nix/store/8yvy428jy2nwq4dhmrcs7gj5r27a2pv6-webkitgtk-2.38.2+abi=4.0/lib/libwebkit2gtk-4.0.so.37: error adding symbols: DSO missing from command line
----
- src/CMakeLists.txt | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 9c5cb96..e92a0e3 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -175,6 +175,11 @@ if (WIN32)
-     target_link_libraries(BambuStudio_app_gui PRIVATE boost_headeronly)
- endif ()
- 
-+# We link against webkit2gtk symbols in src/slic3r/GUI/Widgets/WebView.cpp
-+if (CMAKE_SYSTEM_NAME STREQUAL "Linux")
-+    target_link_libraries(libslic3r_gui "-lwebkit2gtk-4.0")
-+endif ()
-+
- # Link the resources dir to where Slic3r GUI expects it
- set(output_dlls_Release "")
- set(output_dlls_Debug "")
--- 
-2.38.1
-
diff --git a/pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-bambu.patch b/pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-bambu.patch
deleted file mode 100644
index cb7e212144ac..000000000000
--- a/pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-bambu.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
-index 2cdc525..44e6602 100644
---- a/src/libslic3r/CMakeLists.txt
-+++ b/src/libslic3r/CMakeLists.txt
-@@ -533,7 +533,8 @@ target_link_libraries(libslic3r
-     ${OCCT_LIBS}
-     Clipper2
-     mcut
--    opencv_world
-+    opencv_core
-+    opencv_imgproc
-     )
- 
- if(NOT WIN32)
\ No newline at end of file
diff --git a/pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-orca.patch b/pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-orca.patch
deleted file mode 100644
index f558b3099ac3..000000000000
--- a/pkgs/applications/misc/bambu-studio/patches/dont-link-opencv-world-orca.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
-index 38a1b2499..00c9060b3 100644
---- a/src/libslic3r/CMakeLists.txt
-+++ b/src/libslic3r/CMakeLists.txt
-@@ -573,7 +573,8 @@ target_link_libraries(libslic3r
-     mcut
-     JPEG::JPEG
-     qoi
--    opencv_world
-+    opencv_core
-+    opencv_imgproc
-     )
- 
- if(NOT WIN32)
diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
new file mode 100644
index 000000000000..d5aafeb2bb8f
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -0,0 +1,192 @@
+{
+  stdenv,
+  lib,
+  binutils,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wrapGAppsHook3,
+  boost180,
+  cereal,
+  cgal,
+  curl,
+  dbus,
+  eigen,
+  expat,
+  ffmpeg,
+  gcc-unwrapped,
+  glew,
+  glfw,
+  glib,
+  glib-networking,
+  gmp,
+  gst_all_1,
+  gtest,
+  gtk3,
+  hicolor-icon-theme,
+  ilmbase,
+  libpng,
+  mesa,
+  mpfr,
+  nlopt,
+  opencascade-occt_7_6,
+  openvdb,
+  opencv,
+  pcre,
+  systemd,
+  tbb_2021_11,
+  webkitgtk_4_0,
+  wxGTK31,
+  xorg,
+  withSystemd ? stdenv.hostPlatform.isLinux,
+}:
+let
+  wxGTK' =
+    (wxGTK31.override {
+      withCurl = true;
+      withPrivateFonts = true;
+      withWebKit = true;
+    }).overrideAttrs
+      (old: {
+        configureFlags = old.configureFlags ++ [
+          # Disable noisy debug dialogs
+          "--enable-debug=no"
+        ];
+      });
+in
+stdenv.mkDerivation rec {
+  pname = "bambu-studio";
+  version = "01.10.01.50";
+
+  src = fetchFromGitHub {
+    owner = "bambulab";
+    repo = "BambuStudio";
+    rev = "v${version}";
+    hash = "sha256-7mkrPl2CQSfc1lRjl1ilwxdYcK5iRU//QGKmdCicK30=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    binutils
+    boost180
+    cereal
+    cgal
+    curl
+    dbus
+    eigen
+    expat
+    ffmpeg
+    gcc-unwrapped
+    glew
+    glfw
+    glib
+    glib-networking
+    gmp
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-good
+    gtk3
+    hicolor-icon-theme
+    ilmbase
+    libpng
+    mesa.osmesa
+    mpfr
+    nlopt
+    opencascade-occt_7_6
+    openvdb
+    pcre
+    tbb_2021_11
+    webkitgtk_4_0
+    wxGTK'
+    xorg.libX11
+    opencv
+  ] ++ lib.optionals withSystemd [ systemd ] ++ checkInputs;
+
+  patches = [
+    # Fix for webkitgtk linking
+    ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+    # Fix an issue with
+    ./patches/dont-link-opencv-world-bambu.patch
+  ];
+
+  doCheck = true;
+  checkInputs = [ gtest ];
+
+  separateDebugInfo = true;
+
+  # The build system uses custom logic - defined in
+  # cmake/modules/FindNLopt.cmake in the package source - for finding the nlopt
+  # library, which doesn't pick up the package in the nix store.  We
+  # additionally need to set the path via the NLOPT environment variable.
+  NLOPT = nlopt;
+
+  # Disable compiler warnings that clutter the build log.
+  # It seems to be a known issue for Eigen:
+  # http://eigen.tuxfamily.org/bz/show_bug.cgi?id=1221
+  NIX_CFLAGS_COMPILE = toString [
+    "-Wno-ignored-attributes"
+    "-I${opencv.out}/include/opencv4"
+  ];
+
+  # prusa-slicer uses dlopen on `libudev.so` at runtime
+  NIX_LDFLAGS = lib.optionalString withSystemd "-ludev";
+
+  # TODO: macOS
+  prePatch = ''
+    # Since version 2.5.0 of nlopt we need to link to libnlopt, as libnlopt_cxx
+    # now seems to be integrated into the main lib.
+    sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
+  '';
+
+  cmakeFlags = [
+    "-DSLIC3R_STATIC=0"
+    "-DSLIC3R_FHS=1"
+    "-DSLIC3R_GTK=3"
+
+    # Skips installing ffmpeg, since we BYO.
+    "-DFLATPAK=1"
+
+    # BambuStudio-specific
+    "-DBBL_RELEASE_TO_PUBLIC=1"
+    "-DBBL_INTERNAL_TESTING=0"
+    "-DDEP_WX_GTK3=ON"
+    "-DSLIC3R_BUILD_TESTS=0"
+    "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "$out/lib"
+
+      # Fixes intermittent crash
+      # The upstream setup links in glew statically
+      --prefix LD_PRELOAD : "${glew.out}/lib/libGLEW.so"
+    )
+  '';
+
+  # needed to prevent collisions between the LICENSE.txt files of
+  # bambu-studio and orca-slicer.
+  postInstall = ''
+    mv $out/LICENSE.txt $out/share/BambuStudio/LICENSE.txt
+    mv $out/README.md $out/share/BambuStudio/README.md
+  '';
+
+  meta = with lib; {
+    description = "PC Software for BambuLab's 3D printers";
+    homepage = "https://github.com/bambulab/BambuStudio";
+    changelog = "https://github.com/bambulab/BambuStudio/releases/tag/v${version}";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [
+      zhaofengli
+      dsluijk
+    ];
+    mainProgram = "bambu-studio";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/ba/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch b/pkgs/by-name/ba/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
new file mode 100644
index 000000000000..15f1bf8f0b59
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
@@ -0,0 +1,34 @@
+From 7eed499898226222a949a792e0400ec10db4a1c9 Mon Sep 17 00:00:00 2001
+From: Zhaofeng Li <hello@zhaofeng.li>
+Date: Tue, 22 Nov 2022 13:00:39 -0700
+Subject: [PATCH] [not for upstream] CMakeLists: Link against webkit2gtk in
+ libslic3r_gui
+
+WebView.cpp uses symbols from webkitgtk directly. Upstream setup
+links wxGTK statically so webkitgtk is already pulled in.
+
+> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: slic3r/liblibslic3r_gui.a(WebView.cpp.o): undefined reference to symbol 'webkit_web_view_run_javascript_finish'
+> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: /nix/store/8yvy428jy2nwq4dhmrcs7gj5r27a2pv6-webkitgtk-2.38.2+abi=4.0/lib/libwebkit2gtk-4.0.so.37: error adding symbols: DSO missing from command line
+---
+ src/CMakeLists.txt | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 9c5cb96..e92a0e3 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -175,6 +175,11 @@ if (WIN32)
+     target_link_libraries(BambuStudio_app_gui PRIVATE boost_headeronly)
+ endif ()
+ 
++# We link against webkit2gtk symbols in src/slic3r/GUI/Widgets/WebView.cpp
++if (CMAKE_SYSTEM_NAME STREQUAL "Linux")
++    target_link_libraries(libslic3r_gui "-lwebkit2gtk-4.0")
++endif ()
++
+ # Link the resources dir to where Slic3r GUI expects it
+ set(output_dlls_Release "")
+ set(output_dlls_Debug "")
+-- 
+2.38.1
+
diff --git a/pkgs/by-name/ba/bambu-studio/patches/dont-link-opencv-world-bambu.patch b/pkgs/by-name/ba/bambu-studio/patches/dont-link-opencv-world-bambu.patch
new file mode 100644
index 000000000000..cb7e212144ac
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio/patches/dont-link-opencv-world-bambu.patch
@@ -0,0 +1,14 @@
+diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
+index 2cdc525..44e6602 100644
+--- a/src/libslic3r/CMakeLists.txt
++++ b/src/libslic3r/CMakeLists.txt
+@@ -533,7 +533,8 @@ target_link_libraries(libslic3r
+     ${OCCT_LIBS}
+     Clipper2
+     mcut
+-    opencv_world
++    opencv_core
++    opencv_imgproc
+     )
+ 
+ if(NOT WIN32)
\ No newline at end of file
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
new file mode 100644
index 000000000000..6bf780911104
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  bambu-studio,
+}:
+bambu-studio.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    version = "2.2.0";
+    pname = "orca-slicer";
+
+    src = fetchFromGitHub {
+      owner = "SoftFever";
+      repo = "OrcaSlicer";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=";
+    };
+
+    patches = [
+      # Fix for webkitgtk linking
+      ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+      ./patches/dont-link-opencv-world-orca.patch
+    ];
+
+    preFixup = ''
+      gappsWrapperArgs+=(
+        # Fixes blackscreen dialogs
+        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+      )
+    '';
+
+    # needed to prevent collisions between the LICENSE.txt files of
+    # bambu-studio and orca-slicer.
+    postInstall = ''
+      mv $out/LICENSE.txt $out/share/OrcaSlicer/LICENSE.txt
+    '';
+
+    meta = with lib; {
+      description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
+      homepage = "https://github.com/SoftFever/OrcaSlicer";
+      license = licenses.agpl3Only;
+      maintainers = with maintainers; [
+        zhaofengli
+        ovlach
+        pinpox
+      ];
+      mainProgram = "orca-slicer";
+      platforms = platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch b/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
new file mode 100644
index 000000000000..15f1bf8f0b59
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
@@ -0,0 +1,34 @@
+From 7eed499898226222a949a792e0400ec10db4a1c9 Mon Sep 17 00:00:00 2001
+From: Zhaofeng Li <hello@zhaofeng.li>
+Date: Tue, 22 Nov 2022 13:00:39 -0700
+Subject: [PATCH] [not for upstream] CMakeLists: Link against webkit2gtk in
+ libslic3r_gui
+
+WebView.cpp uses symbols from webkitgtk directly. Upstream setup
+links wxGTK statically so webkitgtk is already pulled in.
+
+> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: slic3r/liblibslic3r_gui.a(WebView.cpp.o): undefined reference to symbol 'webkit_web_view_run_javascript_finish'
+> /nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: /nix/store/8yvy428jy2nwq4dhmrcs7gj5r27a2pv6-webkitgtk-2.38.2+abi=4.0/lib/libwebkit2gtk-4.0.so.37: error adding symbols: DSO missing from command line
+---
+ src/CMakeLists.txt | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 9c5cb96..e92a0e3 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -175,6 +175,11 @@ if (WIN32)
+     target_link_libraries(BambuStudio_app_gui PRIVATE boost_headeronly)
+ endif ()
+ 
++# We link against webkit2gtk symbols in src/slic3r/GUI/Widgets/WebView.cpp
++if (CMAKE_SYSTEM_NAME STREQUAL "Linux")
++    target_link_libraries(libslic3r_gui "-lwebkit2gtk-4.0")
++endif ()
++
+ # Link the resources dir to where Slic3r GUI expects it
+ set(output_dlls_Release "")
+ set(output_dlls_Debug "")
+-- 
+2.38.1
+
diff --git a/pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch b/pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch
new file mode 100644
index 000000000000..f558b3099ac3
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch
@@ -0,0 +1,14 @@
+diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
+index 38a1b2499..00c9060b3 100644
+--- a/src/libslic3r/CMakeLists.txt
++++ b/src/libslic3r/CMakeLists.txt
+@@ -573,7 +573,8 @@ target_link_libraries(libslic3r
+     mcut
+     JPEG::JPEG
+     qoi
+-    opencv_world
++    opencv_core
++    opencv_imgproc
+     )
+ 
+ if(NOT WIN32)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a28bb6e49360..654a3e93a295 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15870,10 +15870,6 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  bambu-studio = callPackage ../applications/misc/bambu-studio { };
-
-  orca-slicer = callPackage ../applications/misc/bambu-studio/orca-slicer.nix {};
-
   skrooge = libsForQt5.callPackage ../applications/office/skrooge { };
 
   smartdeblur = libsForQt5.callPackage ../applications/graphics/smartdeblur { };
