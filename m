From: "HurricanePootis" <HurricanePootis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vpkedit: 4.2.2 -> 4.2.3
Date: Sun, 14 Jul 2024 03:32:18 +0000
Message-ID: <326999.patch.86c7f4f3f130@nixpkgs.nixlore.dev>
In-Reply-To: <326999@nixpkgs.nixlore.dev>
References: <326999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326999/commits/86c7f4f3f13043b0fcf6dfae1186f85cfe7a88f0
X-GitHub-Login: HurricanePootis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpkedit/install.diff    | 110 +++++-------------------
 pkgs/by-name/vp/vpkedit/package.nix     |  15 ++--
 pkgs/by-name/vp/vpkedit/pkg-config.diff |  60 +++++++------
 3 files changed, 67 insertions(+), 118 deletions(-)

diff --git a/pkgs/by-name/vp/vpkedit/install.diff b/pkgs/by-name/vp/vpkedit/install.diff
index 394d474646b6..4cd762f891eb 100644
--- a/pkgs/by-name/vp/vpkedit/install.diff
+++ b/pkgs/by-name/vp/vpkedit/install.diff
@@ -1,18 +1,16 @@
 diff --git a/src/installer/_installer.cmake b/src/installer/_installer.cmake
-index 5d617c9..d21274d 100644
+index 8596598..034cbe1 100644
 --- a/src/installer/_installer.cmake
 +++ b/src/installer/_installer.cmake
-@@ -1,94 +1,26 @@
+@@ -1,92 +1,24 @@
  # Set up install rules
- install(TARGETS ${PROJECT_NAME}
+ install(TARGETS ${PROJECT_NAME}cli
 -        DESTINATION .)
 +	DESTINATION "lib/${PROJECT_NAME}")
  
- if(VPKEDIT_BUILD_CLI)
-     install(TARGETS ${PROJECT_NAME}cli
--            DESTINATION .)
-+	    DESTINATION "lib/${PROJECT_NAME}")
- endif()
+ install(TARGETS ${PROJECT_NAME}
+-        DESTINATION .)
++	DESTINATION "lib/${PROJECT_NAME}")
  
  install(FILES
          "${CMAKE_CURRENT_SOURCE_DIR}/CREDITS.md"
@@ -102,7 +100,7 @@ index 5d617c9..d21274d 100644
              RENAME "${PROJECT_NAME}.png")
  
      # MIME type info
-@@ -96,81 +28,20 @@ elseif(UNIX)
+@@ -94,12 +26,11 @@ elseif(UNIX)
              "${CMAKE_CURRENT_LIST_DIR}/deb/mime-type.xml.in"
              "${CMAKE_CURRENT_LIST_DIR}/deb/generated/mime-type.xml")
      install(FILES "${CMAKE_CURRENT_LIST_DIR}/deb/generated/mime-type.xml"
@@ -114,85 +112,23 @@ index 5d617c9..d21274d 100644
 +            DESTINATION "share/icons/hicolor/128x128/mimetypes/"
              RENAME "application-x-vpkedit.png")
 -endif()
--
--# CPack stuff
--set(CPACK_PACKAGE_NAME ${PROJECT_NAME_PRETTY})
--set(CPACK_PACKAGE_VENDOR ${PROJECT_ORGANIZATION_NAME})
--set(CPACK_PACKAGE_CONTACT "lauralewisdev@gmail.com")
--set(CPACK_PACKAGE_DESCRIPTION ${CMAKE_PROJECT_DESCRIPTION})
--set(CPACK_PACKAGE_DESCRIPTION_SUMMARY ${CPACK_PACKAGE_DESCRIPTION})
--set(CPACK_PACKAGE_INSTALL_DIRECTORY ${CPACK_PACKAGE_NAME})
--set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")
--set(CPACK_RESOURCE_FILE_README "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
--set(CPACK_MONOLITHIC_INSTALL ON)
--set(CPACK_PACKAGE_EXECUTABLES ${PROJECT_NAME} ${PROJECT_NAME_PRETTY})
--if(WIN32)
--    set(CPACK_GENERATOR "NSIS")
--    set(CPACK_NSIS_EXECUTABLES_DIRECTORY ".")
--    set(CPACK_NSIS_ENABLE_UNINSTALL_BEFORE_INSTALL ON)
--    set(CPACK_NSIS_DISPLAY_NAME ${PROJECT_NAME_PRETTY})
--    set(CPACK_NSIS_PACKAGE_NAME ${PROJECT_NAME_PRETTY})
--    set(CPACK_NSIS_MUI_ICON "${CMAKE_CURRENT_LIST_DIR}/../shared/res/logo.ico")
--    set(CPACK_NSIS_INSTALLED_ICON_NAME "${PROJECT_NAME}.exe")
--    set(CPACK_NSIS_URL_INFO_ABOUT "${CMAKE_PROJECT_HOMEPAGE_URL}")
--    set(CPACK_NSIS_MANIFEST_DPI_AWARE ON)
--    set(HELP_QUOTE "\"") # CMake is shit
--    set(CPACK_NSIS_EXTRA_INSTALL_COMMANDS "
--            WriteRegStr HKCR '.bmz' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.bsp' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.fpx' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.gcf' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.gma' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.grp' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.pak' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.pck' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '.vpk' '' '${PROJECT_NAME_PRETTY}'
--            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}' '' 'VPKEdit Pack File'
--            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}\\\\shell' '' 'open'
--            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}\\\\DefaultIcon' '' '$INSTDIR\\\\${PROJECT_NAME}.exe,0'
--            WriteRegStr HKCR '${PROJECT_NAME_PRETTY}\\\\shell\\\\open\\\\command' '' '$INSTDIR\\\\${PROJECT_NAME}.exe \\${HELP_QUOTE}%1\\${HELP_QUOTE}'
--            System::Call 'Shell32::SHChangeNotify(i 0x8000000, i 0, i 0, i 0)'
--        ")
--    set(CPACK_NSIS_EXTRA_UNINSTALL_COMMANDS "
--            DeleteRegKey HKCR '.bmz'
--            DeleteRegKey HKCR '.bsp'
--            DeleteRegKey HKCR '.fpx'
--            DeleteRegKey HKCR '.gcf'
--            DeleteRegKey HKCR '.gma'
--            DeleteRegKey HKCR '.grp'
--            DeleteRegKey HKCR '.pak'
--            DeleteRegKey HKCR '.pck'
--            DeleteRegKey HKCR '.vpk'
--            DeleteRegKey HKCR '${PROJECT_NAME_PRETTY}'
--        ")
--else()
--    set(CPACK_GENERATOR "DEB")
--    set(CPACK_STRIP_FILES ON)
--    set(CPACK_DEBIAN_PACKAGE_MAINTAINER "${CPACK_PACKAGE_VENDOR} <${CPACK_PACKAGE_CONTACT}>")
--    set(CPACK_PACKAGING_INSTALL_PREFIX "/opt/${PROJECT_NAME}")
--    set(CPACK_DEBIAN_PACKAGE_DEPENDS "libxcb-cursor0")
--    set(CPACK_DEBIAN_COMPRESSION_TYPE "zstd")
+ 
+ # CPack stuff
+ set(CPACK_PACKAGE_NAME ${PROJECT_NAME_PRETTY})
+@@ -160,12 +91,12 @@ else()
+     set(CPACK_DEBIAN_COMPRESSION_TYPE "zstd")
  
      # Add symlinks so it can be ran from anywhere
--    if(VPKEDIT_BUILD_CLI)
--        install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli)")
--        install(FILES
--                "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli"
--                DESTINATION "/usr/bin")
--    endif()
+-    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli)")
++    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink lib/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli)")
+     install(FILES "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli"
+-            DESTINATION "/usr/bin")
++            DESTINATION "bin")
+ 
 -    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink /opt/${PROJECT_NAME}/${PROJECT_NAME} ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME})")
--    install(FILES
--            "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}"
++    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink lib/${PROJECT_NAME}/${PROJECT_NAME} ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME})")
+     install(FILES "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}"
 -            DESTINATION "/usr/bin")
--endif()
--include(CPack)
-+    #if(VPKEDIT_BUILD_CLI)
-+    #    install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink lib/${PROJECT_NAME}/${PROJECT_NAME}cli ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli)")
-+    #    install(FILES
-+    #         "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}cli"
-+    #            DESTINATION "bin")
-+	#endif()
-+	#install(CODE "execute_process(COMMAND ${CMAKE_COMMAND} -E create_symlink lib/${PROJECT_NAME}/${PROJECT_NAME} ${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME})")
-+	#install(FILES
-+	#   "${CMAKE_CURRENT_LIST_DIR}/deb/generated/${PROJECT_NAME}"
-+	#   DESTINATION "bin")
++            DESTINATION "bin")
+ endif()
+ include(CPack)
diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
index 00b21b91e9f5..75c3caa4a8dc 100644
--- a/pkgs/by-name/vp/vpkedit/package.nix
+++ b/pkgs/by-name/vp/vpkedit/package.nix
@@ -2,28 +2,31 @@
 , pkg-config, rapidjson, }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpkedit";
-  version = "4.2.2";
+  version = "4.2.3";
 
   src = fetchFromGitHub {
     owner = "craftablescience";
     repo = "VPKEdit";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-akg8+bj1z2JAfdKOUMsN9zJF2HCae7DUg9S6w6cldTM=";
+    hash = "sha256-k5WP8U/rkhIHtb03dWZwE3813rPZEPMCy3FeBGLSbP0=";
     fetchSubmodules = true;
+    deepClone = true;
   };
 
-  cmakeFlags = [ "-DVPKEDIT_BUILD_LIBC=OFF" ];
   patches = [ ./pkg-config.diff ./install.diff ./desktop.diff ];
 
+  postPatch = ''
+    sed -i '5s/^/#include <algorithm>/' "src/shared/thirdparty/sourcepp/src/fgdpp/fgdpp.cpp"
+  '';
+
   buildInputs = with qt6;
     [ qtbase qttools ] ++ [ cryptopp minizip-ng pkg-config rapidjson ];
 
   nativeBuildInputs = [ makeWrapper qt6.wrapQtAppsHook cmake ];
 
   postInstall = ''
-    mkdir "$out/bin"
-    ln -s "$out/lib/vpkedit/vpkedit" "$out/bin/vpkedit"
-    ln -s "$out/lib/vpkedit/vpkeditcli" "$out/bin/vpkeditcli"
+    ln -sf "$out/lib/vpkedit/vpkedit" "$out/bin/vpkedit"
+    ln -sf "$out/lib/vpkedit/vpkeditcli" "$out/bin/vpkeditcli"
   '';
 
   meta = {
diff --git a/pkgs/by-name/vp/vpkedit/pkg-config.diff b/pkgs/by-name/vp/vpkedit/pkg-config.diff
index 1f6eff6f50ea..01f8cba126e3 100644
--- a/pkgs/by-name/vp/vpkedit/pkg-config.diff
+++ b/pkgs/by-name/vp/vpkedit/pkg-config.diff
@@ -1,34 +1,44 @@
-diff --git a/src/lib/_lib.cmake b/src/lib/_lib.cmake
-index 1f3fa10..2ebf0d1 100644
---- a/src/lib/_lib.cmake
-+++ b/src/lib/_lib.cmake
-@@ -1,10 +1,6 @@
- # For various cryptographic algorithms
+diff --git a/ext/_ext.cmake b/ext/_ext.cmake
+index 280c276..be81ef6 100644
+--- a/src/shared/thirdparty/sourcepp/ext/_ext.cmake
++++ b/src/shared/thirdparty/sourcepp/ext/_ext.cmake
+@@ -9,11 +9,9 @@ add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/compressonator")
+ 
+ 
+ # cryptopp
 -if (NOT TARGET cryptopp::cryptopp)
--	set(CRYPTOPP_BUILD_TESTING OFF CACHE INTERNAL "")
--	set(CRYPTOPP_INSTALL       OFF CACHE INTERNAL "")
--	add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/thirdparty/cryptopp")
+-    set(CRYPTOPP_BUILD_TESTING OFF CACHE INTERNAL "")
+-    set(CRYPTOPP_INSTALL       OFF CACHE INTERNAL "")
+-    add_subdirectory("${CMAKE_CURRENT_LIST_DIR}/cryptopp")
 -endif()
--
 +include(FindPkgConfig)
 +pkg_search_module(cryptopp REQUIRED libcryptopp)
- # For parsing BSP pack lumps and very basic uncompressed/LZMA-compressed ZIP files
- if (NOT TARGET MINIZIP::minizip)
- 	set(MZ_COMPAT           OFF CACHE INTERNAL "")
-@@ -79,12 +75,15 @@ vpkedit_configure_target(lib${PROJECT_NAME})
++
  
- set_target_properties(lib${PROJECT_NAME} PROPERTIES PREFIX "")
  
--target_link_libraries(lib${PROJECT_NAME} PUBLIC cryptopp::cryptopp MINIZIP::minizip)
-+target_link_libraries(lib${PROJECT_NAME} PUBLIC ${cryptopp_LIBRARIES} MINIZIP::minizip)
+ # ice
+diff --git a/src/sourcepp/_sourcepp.cmake b/src/sourcepp/_sourcepp.cmake
+index 2cf6081..d69a59f 100644
+--- a/src/shared/thirdparty/sourcepp/src/sourcepp/_sourcepp.cmake
++++ b/src/shared/thirdparty/sourcepp/src/sourcepp/_sourcepp.cmake
+@@ -23,6 +23,8 @@ add_library(${PROJECT_NAME} STATIC
+         "${CMAKE_CURRENT_LIST_DIR}/parser/Text.cpp"
+         "${CMAKE_CURRENT_LIST_DIR}/string/String.cpp")
  
- target_include_directories(
- 		lib${PROJECT_NAME} PUBLIC
-+		"${cryptopp_INCLUDE_DIRS}"
- 		"${CMAKE_CURRENT_SOURCE_DIR}/include")
+-target_link_libraries(${PROJECT_NAME} PUBLIC bufferstream cryptopp::cryptopp)
++target_link_libraries(${PROJECT_NAME} PUBLIC bufferstream ${cryptopp_LIBRARIES})
  
-+target_compile_options(lib${PROJECT_NAME} PUBLIC ${cryptopp_CFLAGS_OTHER})
+-target_include_directories(${PROJECT_NAME} PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include")
++target_include_directories(${PROJECT_NAME} PUBLIC "${cryptopp_INCLUDE_DIRS}" "${CMAKE_CURRENT_SOURCE_DIR}/include")
 +
- if(VPKEDIT_BUILD_FOR_STRATA_SOURCE)
- 	target_compile_definitions(lib${PROJECT_NAME} PUBLIC -DVPKEDIT_BUILD_FOR_STRATA_SOURCE)
- endif()
++target_compile_options(${PROJECT_NAME} PUBLIC ${cryptopp_CFLAGS_OTHER})
+diff --git a/src/vpkpp/_vpkpp.cmake b/src/vpkpp/_vpkpp.cmake
+index 418dc75..5658ecc 100644
+--- a/src/shared/thirdparty/sourcepp/src/vpkpp/_vpkpp.cmake
++++ b/src/shared/thirdparty/sourcepp/src/vpkpp/_vpkpp.cmake
+@@ -1,4 +1,4 @@
+-add_pretty_parser(vpkpp DEPS bsppp cryptopp::cryptopp kvpp MINIZIP::minizip SOURCES
++add_pretty_parser(vpkpp DEPS bsppp ${cryptopp_LIBRARIES} kvpp MINIZIP::minizip SOURCES
+         "${CMAKE_CURRENT_SOURCE_DIR}/include/vpkpp/format/BSP.h"
+         "${CMAKE_CURRENT_SOURCE_DIR}/include/vpkpp/format/FPX.h"
+         "${CMAKE_CURRENT_SOURCE_DIR}/include/vpkpp/format/GCF.h"
