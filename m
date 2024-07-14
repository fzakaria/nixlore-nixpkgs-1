From: "HurricanePootis" <53066639+HurricanePootis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vpkedit: init at 4.2.2
Date: Sun, 14 Jul 2024 03:32:15 +0000
Message-ID: <326999.patch.ac7cb1e54b84@nixpkgs.nixlore.dev>
In-Reply-To: <326999@nixpkgs.nixlore.dev>
References: <326999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326999/commits/ac7cb1e54b847ec0cb01ca5a13a2c6c4b2744935
X-GitHub-Login: HurricanePootis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpkedit/desktop.diff    |  13 ++
 pkgs/by-name/vp/vpkedit/install.diff    | 198 ++++++++++++++++++++++++
 pkgs/by-name/vp/vpkedit/package.nix     |  62 ++++++++
 pkgs/by-name/vp/vpkedit/pkg-config.diff |  34 ++++
 4 files changed, 307 insertions(+)
 create mode 100644 pkgs/by-name/vp/vpkedit/desktop.diff
 create mode 100644 pkgs/by-name/vp/vpkedit/install.diff
 create mode 100644 pkgs/by-name/vp/vpkedit/package.nix
 create mode 100644 pkgs/by-name/vp/vpkedit/pkg-config.diff

diff --git a/pkgs/by-name/vp/vpkedit/desktop.diff b/pkgs/by-name/vp/vpkedit/desktop.diff
new file mode 100644
index 000000000000..fc9a9b5f5da9
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/desktop.diff
@@ -0,0 +1,13 @@
+diff --git a/src/installer/deb/desktop.in b/src/installer/deb/desktop.in
+index 6caf29b..6593d9e 100644
+--- a/src/installer/deb/desktop.in
++++ b/src/installer/deb/desktop.in
+@@ -2,7 +2,7 @@
+ Version=${PROJECT_VERSION}
+ Name=${PROJECT_NAME_PRETTY}
+ Comment=${PROJECT_DESCRIPTION}
+-Exec=/opt/${PROJECT_NAME}/${PROJECT_NAME} %f
++Exec=${PROJECT_NAME} %f
+ Icon=${PROJECT_NAME}
+ Terminal=false
+ Type=Application
diff --git a/pkgs/by-name/vp/vpkedit/install.diff b/pkgs/by-name/vp/vpkedit/install.diff
new file mode 100644
index 000000000000..394d474646b6
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/install.diff
@@ -0,0 +1,198 @@
+diff --git a/src/installer/_installer.cmake b/src/installer/_installer.cmake
+index 5d617c9..d21274d 100644
+--- a/src/installer/_installer.cmake
++++ b/src/installer/_installer.cmake
+@@ -1,94 +1,26 @@
+ # Set up install rules
+ install(TARGETS ${PROJECT_NAME}
+-        DESTINATION .)
++	DESTINATION "lib/${PROJECT_NAME}")
+ 
+ if(VPKEDIT_BUILD_CLI)
+     install(TARGETS ${PROJECT_NAME}cli
+-            DESTINATION .)
++	    DESTINATION "lib/${PROJECT_NAME}")
+ endif()
+ 
+ install(FILES
+         "${CMAKE_CURRENT_SOURCE_DIR}/CREDITS.md"
+         "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE"
+         "${CMAKE_CURRENT_LIST_DIR}/.nonportable"
+-        DESTINATION .)
+-
+-if(WIN32)
+-    install(IMPORTED_RUNTIME_ARTIFACTS
+-            Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::OpenGL Qt6::OpenGLWidgets
+-            RUNTIME DESTINATION .
+-            LIBRARY DESTINATION .)
+-
+-    install(FILES "${QT_BASEDIR}/bin/opengl32sw.dll"
+-            DESTINATION .)
+-
+-    install(FILES
+-            "${QT_BASEDIR}/plugins/imageformats/qjpeg${QT_LIB_SUFFIX}.dll"
+-            "${QT_BASEDIR}/plugins/imageformats/qtga${QT_LIB_SUFFIX}.dll"
+-            "${QT_BASEDIR}/plugins/imageformats/qwebp${QT_LIB_SUFFIX}.dll"
+-            DESTINATION imageformats)
+-
+-    install(FILES "${QT_BASEDIR}/plugins/platforms/qwindows${QT_LIB_SUFFIX}.dll"
+-            DESTINATION platforms)
+-
+-    install(FILES "${QT_BASEDIR}/plugins/styles/qwindowsvistastyle${QT_LIB_SUFFIX}.dll"
+-            DESTINATION styles)
+-
+-    install(FILES
+-            "${QT_BASEDIR}/plugins/tls/qcertonlybackend${QT_LIB_SUFFIX}.dll"
+-            "${QT_BASEDIR}/plugins/tls/qschannelbackend${QT_LIB_SUFFIX}.dll"
+-            DESTINATION tls)
+-elseif(UNIX)
+-    if (DEFINED QT_BASEDIR)
+-        # If this is a custom install, we've copied the Qt libraries to the build directory and done special fixups
+-        install(FILES
+-                "${CMAKE_BINARY_DIR}/libQt6Core.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6Gui.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6Widgets.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6Network.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6OpenGL.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6OpenGLWidgets.so.6"
+-
+-                # Required by plugins
+-                "${CMAKE_BINARY_DIR}/libicudata.so.56"
+-                "${CMAKE_BINARY_DIR}/libicui18n.so.56"
+-                "${CMAKE_BINARY_DIR}/libicuuc.so.56"
+-                "${CMAKE_BINARY_DIR}/libQt6DBus.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6EglFSDeviceIntegration.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6EglFsKmsSupport.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6WaylandClient.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6WaylandEglClientHwIntegration.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6WlShellIntegration.so.6"
+-                "${CMAKE_BINARY_DIR}/libQt6XcbQpa.so.6"
+-                DESTINATION .)
+-
+-        install(DIRECTORY
+-                "${CMAKE_BINARY_DIR}/egldeviceintegrations"
+-                "${CMAKE_BINARY_DIR}/imageformats"
+-                "${CMAKE_BINARY_DIR}/platforminputcontexts"
+-                "${CMAKE_BINARY_DIR}/platforms"
+-                "${CMAKE_BINARY_DIR}/platformthemes"
+-                "${CMAKE_BINARY_DIR}/tls"
+-                "${CMAKE_BINARY_DIR}/wayland-decoration-client"
+-                "${CMAKE_BINARY_DIR}/wayland-graphics-integration-client"
+-                "${CMAKE_BINARY_DIR}/wayland-shell-integration"
+-                "${CMAKE_BINARY_DIR}/xcbglintegrations"
+-                DESTINATION .)
+-    else()
+-        install(IMPORTED_RUNTIME_ARTIFACTS
+-                Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::OpenGL Qt6::OpenGLWidgets
+-                RUNTIME DESTINATION .
+-                LIBRARY DESTINATION .)
+-    endif()
++	DESTINATION "lib/${PROJECT_NAME}")
+ 
+     # Desktop file
+     configure_file(
+             "${CMAKE_CURRENT_LIST_DIR}/deb/desktop.in"
+             "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}.desktop")
+     install(FILES "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}.desktop"
+-            DESTINATION "/usr/share/applications/")
++            DESTINATION "share/applications/")
+     install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
+-            DESTINATION "/usr/share/pixmaps/"
++            DESTINATION "share/pixmaps/"
+             RENAME "${PROJECT_NAME}.png")
+ 
+     # MIME type info
+@@ -96,81 +28,20 @@ elseif(UNIX)
+             "${CMAKE_CURRENT_LIST_DIR}/deb/mime-type.xml.in"
+             "${CMAKE_CURRENT_LIST_DIR}/deb/generated/mime-type.xml")
+     install(FILES "${CMAKE_CURRENT_LIST_DIR}/deb/generated/mime-type.xml"
+-            DESTINATION "/usr/share/mime/packages/"
++            DESTINATION "share/mime/packages/"
+             RENAME "${PROJECT_NAME}.xml")
+     install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/branding/logo.png"
+-            DESTINATION "/usr/share/icons/hicolor/128x128/mimetypes/"
++            DESTINATION "share/icons/hicolor/128x128/mimetypes/"
+             RENAME "application-x-vpkedit.png")
+-endif()
+-
+-# CPack stuff
+-set(CPACK_PACKAGE_NAME ${PROJECT_NAME_PRETTY})
+-set(CPACK_PACKAGE_VENDOR ${PROJECT_ORGANIZATION_NAME})
+-set(CPACK_PACKAGE_CONTACT "lauralewisdev@gmail.com")
+-set(CPACK_PACKAGE_DESCRIPTION ${CMAKE_PROJECT_DESCRIPTION})
+-set(CPACK_PACKAGE_DESCRIPTION_SUMMARY ${CPACK_PACKAGE_DESCRIPTION})
+-set(CPACK_PACKAGE_INSTALL_DIRECTORY ${CPACK_PACKAGE_NAME})
+-set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")
+-set(CPACK_RESOURCE_FILE_README "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
+-set(CPACK_MONOLITHIC_INSTALL ON)
+-set(CPACK_PACKAGE_EXECUTABLES ${PROJECT_NAME} ${PROJECT_NAME_PRETTY})
+-if(WIN32)
+-    set(CPACK_GENERATOR "NSIS")
+-    set(CPACK_NSIS_EXECUTABLES_DIRECTORY ".")
+-    set(CPACK_NSIS_ENABLE_UNINSTALL_BEFORE_INSTALL ON)
+-    set(CPACK_NSIS_DISPLAY_NAME ${PROJECT_NAME_PRETTY})
+-    set(CPACK_NSIS_PACKAGE_NAME ${PROJECT_NAME_PRETTY})
+-    set(CPACK_NSIS_MUI_ICON "${CMAKE_CURRENT_LIST_DIR}/../shared/res/logo.ico")
+-    set(CPACK_NSIS_INSTALLED_ICON_NAME "${PROJECT_NAME}.exe")
+-    set(CPACK_NSIS_URL_INFO_ABOUT "${CMAKE_PROJECT_HOMEPAGE_URL}")
+-    set(CPACK_NSIS_MANIFEST_DPI_AWARE ON)
+-    set(HELP_QUOTE "\"") # CMake is shit
+-    set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "
+-            WriteRegStr HKCR '.bmz' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.bsp' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.fpx' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.gcf' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.gma' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.grp' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.pak' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.pck' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '.vpk' '' '${PROJECT_NAME_PRETTY}'
+-            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}' '' 'VPKEdit Pack File'
+-            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}\\\\shell' '' 'open'
+-            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}\\\\DefaultIcon' '' '$INSTDIR\\\\${PROJECT_NAME}.exe,0'
+-            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}\\\\shell\\\\open\\\\command' '' '$INSTDIR\\\\${PROJECT_NAME}.exe \\${HELP_QUOTE}%1\\${HELP_QUOTE}'
+-            System::Call 'Shell32::SHChangeNotify(i 0x8000000, i 0, i 0, i 0)'
+-        ")
+-    set(CPACK_NSIS_EXTRA_UNINSTALL_COMMANDS "
+-            DeleteRegKey HKCR '.bmz'
+-            DeleteRegKey HKCR '.bsp'
+-            DeleteRegKey HKCR '.fpx'
+-            DeleteRegKey HKCR '.gcf'
+-            DeleteRegKey HKCR '.gma'
+-            DeleteRegKey HKCR '.grp'
+-            DeleteRegKey HKCR '.pak'
+-            DeleteRegKey HKCR '.pck'
+-            DeleteRegKey HKCR '.vpk'
+-            DeleteRegKey HKCR '${PROJECT_NAME_PRETTY}'
+-        ")
+-else()
+-    set(CPACK_GENERATOR "DEB")
+-    set(CPACK_STRIP_FILES ON)
+-    set(CPACK_DEBIAN_PACKAGE_MAINTAINER "${CPACK_PACKAGE_VENDOR} <${CPACK_PACKAGE_CONTACT}>")
+-    set(CPACK_PACKAGING_INSTALL_PREFIX "/opt/${PROJECT_NAME}")
+-    set(CPACK_DEBIAN_PACKAGE_DEPENDS "libxcb-cursor0")
+-    set(CPACK_DEBIAN_COMPRESSION_TYPE "zstd")
+ 
+     # Add symlinks so it can be ran from anywhere
+-    if(VPKEDIT_BUILD_CLI)
+-        install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli)")
+-        install(FILES
+-                "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli"
+-                DESTINATION "/usr/bin")
+-    endif()
+-    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME} ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME})")
+-    install(FILES
+-            "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}"
+-            DESTINATION "/usr/bin")
+-endif()
+-include(CPack)
++    #if(VPKEDIT_BUILD_CLI)
++    #    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink lib/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli)")
++    #    install(FILES
++    #         "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli"
++    #            DESTINATION "bin")
++	#endif()
++	#install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink lib/${PROJECT_NAME}/${PROJECT_NAME} ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME})")
++	#install(FILES
++	#   "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}"
++	#   DESTINATION "bin")
diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
new file mode 100644
index 000000000000..1de4efc664f3
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  makeWrapper,
+  qt6,
+  cryptopp,
+  minizip-ng,
+  pkg-config,
+  rapidjson,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vpkedit";
+  version = "4.2.2";
+
+  src = fetchFromGitHub {
+    owner = "craftablescience";
+    repo = "VPKEdit";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-akg8+bj1z2JAfdKOUMsN9zJF2HCae7DUg9S6w6cldTM=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [ "-DVPKEDIT_BUILD_LIBC=OFF" ];
+  patches = [ ./pkg-config.diff ./install.diff ./desktop.diff ];
+
+  buildInputs =
+    with qt6;
+    [
+      qtbase
+      qttools
+    ]
+    ++ [
+      cryptopp
+      minizip-ng
+      pkg-config
+      rapidjson
+    ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    qt6.wrapQtAppsHook
+    cmake
+  ];
+
+  postInstall = ''
+  mkdir "$out/bin"
+  ln -s "$out/lib/vpkedit/vpkedit" "$out/bin/vpkedit"
+  ln -s "$out/lib/vpkedit/vpkeditcli" "$out/bin/vpkeditcli"
+  '';
+
+  meta = {
+    description = "A CLI/GUI tool to create, read, and write several pack file formats.";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/craftablescience/VPKEdit/";
+    mainProgram = "vpkedit";
+    maintainers = with lib.maintainers; [
+      hurricanepootis
+    ];
+  };
+})
diff --git a/pkgs/by-name/vp/vpkedit/pkg-config.diff b/pkgs/by-name/vp/vpkedit/pkg-config.diff
new file mode 100644
index 000000000000..1f6eff6f50ea
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/pkg-config.diff
@@ -0,0 +1,34 @@
+diff --git a/src/lib/_lib.cmake b/src/lib/_lib.cmake
+index 1f3fa10..2ebf0d1 100644
+--- a/src/lib/_lib.cmake
++++ b/src/lib/_lib.cmake
+@@ -1,10 +1,6 @@
+ # For various cryptographic algorithms
+-if (NOT TARGET cryptopp::cryptopp)
+-	set(CRYPTOPP_BUILD_TESTING OFF CACHE INTERNAL "")
+-	set(CRYPTOPP_INSTALL       OFF CACHE INTERNAL "")
+-	add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/thirdparty/cryptopp")
+-endif()
+-
++include(FindPkgConfig)
++pkg_search_module(cryptopp REQUIRED libcryptopp)
+ # For parsing BSP pack lumps and very basic uncompressed/LZMA-compressed ZIP files
+ if (NOT TARGET MINIZIP::minizip)
+ 	set(MZ_COMPAT           OFF CACHE INTERNAL "")
+@@ -79,12 +75,15 @@ vpkedit_configure_target(lib${PROJECT_NAME})
+ 
+ set_target_properties(lib${PROJECT_NAME} PROPERTIES PREFIX "")
+ 
+-target_link_libraries(lib${PROJECT_NAME} PUBLIC cryptopp::cryptopp MINIZIP::minizip)
++target_link_libraries(lib${PROJECT_NAME} PUBLIC ${cryptopp_LIBRARIES} MINIZIP::minizip)
+ 
+ target_include_directories(
+ 		lib${PROJECT_NAME} PUBLIC
++		"${cryptopp_INCLUDE_DIRS}"
+ 		"${CMAKE_CURRENT_SOURCE_DIR}/include")
+ 
++target_compile_options(lib${PROJECT_NAME} PUBLIC ${cryptopp_CFLAGS_OTHER})
++
+ if(VPKEDIT_BUILD_FOR_STRATA_SOURCE)
+ 	target_compile_definitions(lib${PROJECT_NAME} PUBLIC -DVPKEDIT_BUILD_FOR_STRATA_SOURCE)
+ endif()
