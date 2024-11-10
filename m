From: "Bruno Rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update ignore-etc-os-release.patch
Date: Sun, 10 Nov 2024 22:57:47 +0000
Message-ID: <355089.patch.c13decd85f33@nixpkgs.nixlore.dev>
In-Reply-To: <355089@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089/commits/c13decd85f33e5a75f72b60c776a76cb88af2379
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rstudio/ignore-etc-os-release.patch       | 117 ------------------
 1 file changed, 117 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch b/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
index a474ce73bf13..4a8c5274d657 100644
--- a/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
+++ b/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
@@ -42,120 +42,3 @@ index 81a9e1f..8b13789 100644
 -	separate_arguments(VALUE UNIX_COMMAND "${VALUE}")
 -	set("OS_RELEASE_${KEY}" "${VALUE}" CACHE INTERNAL "/etc/os-release: ${KEY}")
 -endforeach()
- 
-diff --git a/package/linux/.gitignore b/package/linux/.gitignore
-index 185956a..69d0c36 100644
---- a/package/linux/.gitignore
-+++ b/package/linux/.gitignore
-@@ -1,3 +1 @@
--iterate*
--cmake*
--
-+iterate*
-\ No newline at end of file
-diff --git a/package/linux/CMakeLists.txt b/package/linux/CMakeLists.txt
-index e8272ee..217f5b5 100644
---- a/package/linux/CMakeLists.txt
-+++ b/package/linux/CMakeLists.txt
-@@ -147,78 +147,6 @@ if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/CMakeOverlay.txt")
-    include(CMakeOverlay.txt)
- endif()
- 
--# dynamically configured debian control scripts--process to temporary files
--configure_file(${CMAKE_CURRENT_SOURCE_DIR}/debian-control/${DEBIAN_POSTINST}
--               ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postinst)
--configure_file(${CMAKE_CURRENT_SOURCE_DIR}/debian-control/${DEBIAN_POSTRM}
--               ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postrm)
--
--# Lintian insists on 0755 permissions on postinst and postrm files, but by
--# default CMake just copies the permissions set on the original (*.in) files,
--# which can change when those files are created/altered by source control. We
--# set 0755 manually on these files to avoid any dependencies on particular
--# permissions bits on the source files.
--file(COPY ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postinst
--          ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postrm
--          DESTINATION ${CMAKE_CURRENT_BINARY_DIR}/debian-control
--          FILE_PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ
--          GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
--
--set(CPACK_DEBIAN_PACKAGE_CONTROL_EXTRA "${CMAKE_CURRENT_BINARY_DIR}/debian-control/postinst;${CMAKE_CURRENT_BINARY_DIR}/debian-control/postrm")
--
--# dynamically configured rpm scripts (only works with cmake 2.8.1 or higher).
--# alternatively you can get CPackRPM.cmake from the cmake tip and copy it into
--# your local cmake modules directory -- this is what we currently do
--configure_file(${CMAKE_CURRENT_SOURCE_DIR}/rpm-script/${RPM_POSTINST}
--               ${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postinst.sh)
--configure_file(${CMAKE_CURRENT_SOURCE_DIR}/rpm-script/${RPM_POSTRM}
--               ${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postrm.sh)
--
--set(CPACK_RPM_SPEC_INSTALL_POST "/bin/true")
--set(CPACK_RPM_POST_INSTALL_SCRIPT_FILE "${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postinst.sh")
--set(CPACK_RPM_POST_UNINSTALL_SCRIPT_FILE "${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postrm.sh")
--
--# /usr and /usr/lib are already present in CPACK_RPM_EXCLUDE_FROM_AUTO_FILELIST,
--# but some Linux distributions complain without this explicit suppression
--set(CPACK_RPM_SPEC_MORE_DEFINE "%define ignore \#")
--set(CPACK_RPM_USER_FILELIST
--  "%ignore /usr"
--  "%ignore /usr/lib")
--
--set(CPACK_RPM_EXCLUDE_FROM_AUTO_FILELIST_ADDITION
--  "/usr/share/applications"
--  "/usr/share/icons"
--  "/usr/share/pixmaps"
--  "/usr/share/mime/packages"
--  "/usr/share/mime"
--  "/usr/share/icons/hicolor"
--  "/usr/share/icons/hicolor/16x16"
--  "/usr/share/icons/hicolor/16x16/apps"
--  "/usr/share/icons/hicolor/24x24/apps"
--  "/usr/share/icons/hicolor/256x256/apps"
--  "/usr/share/icons/hicolor/32x32/apps"
--  "/usr/share/icons/hicolor/48x48/apps"
--  "/usr/share/icons/hicolor/24x24"
--  "/usr/share/icons/hicolor/256x256"
--  "/usr/share/icons/hicolor/32x32"
--  "/usr/share/icons/hicolor/48x48"
--  "/usr/share/icons/hicolor"
--  "/usr/share/icons/hicolor/16x16"
--  "/usr/share/icons/hicolor/16x16/apps"
--  "/usr/share/icons/hicolor/24x24/apps"
--  "/usr/share/icons/hicolor/256x256/apps"
--  "/usr/share/icons/hicolor/32x32/apps"
--  "/usr/share/icons/hicolor/48x48/apps"
--  "/usr/share/icons/hicolor/16x16/mimetypes"
--  "/usr/share/icons/hicolor/24x24/mimetypes"
--  "/usr/share/icons/hicolor/256x256/mimetypes"
--  "/usr/share/icons/hicolor/32x32/mimetypes"
--  "/usr/share/icons/hicolor/48x48/mimetypes"
--  "/usr/share/icons/hicolor/24x24"
--  "/usr/share/icons/hicolor/256x256"
--  "/usr/share/icons/hicolor/32x32"
--  "/usr/share/icons/hicolor/48x48")
--
- # package file name
- if(DEFINED RSTUDIO_PACKAGE_FILE_NAME_OVERRIDE)
-   set(RSTUDIO_PACKAGE_FILE_NAME "${RSTUDIO_PACKAGE_FILE_NAME_OVERRIDE}")
-diff --git a/src/cpp/session/CMakeLists.txt b/src/cpp/session/CMakeLists.txt
-index d63daff..c46d75d 100644
---- a/src/cpp/session/CMakeLists.txt
-+++ b/src/cpp/session/CMakeLists.txt
-@@ -455,18 +455,6 @@ endforeach()
- configure_file(${CMAKE_CURRENT_SOURCE_DIR}/../../../NOTICE
-                ${CMAKE_CURRENT_SOURCE_DIR}/resources COPYONLY)
- 
--# configure custom panmirror script into the resources directory
--#
--# On Linux and Windows builders, found in the tools directory, on Mac and dev
--# environments found in the source tree.
--set(RSTUDIO_PANMIRROR_SCRIPT ${CMAKE_CURRENT_SOURCE_DIR}/../../gwt/lib/quarto/packages/editor-server/src/resources/md-writer.lua)
--if(NOT EXISTS "${RSTUDIO_PANMIRROR_SCRIPT}")
--   set(RSTUDIO_PANMIRROR_SCRIPT ${RSTUDIO_TOOLS_ROOT}/../src/gwt/lib/quarto/packages/editor-server/src/resources/md-writer.lua)
--endif()
--file(MAKE_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/resources/panmirror-scripts)
--configure_file(${RSTUDIO_PANMIRROR_SCRIPT}
--               ${CMAKE_CURRENT_SOURCE_DIR}/resources/panmirror-scripts/ COPYONLY)
--
- # set include directories
- include_directories(
-    include
