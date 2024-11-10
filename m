From: "Bruno Rodrigues" <bruno.rodrigues@mesr.etat.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] rstudio: 2024.04.02+764 -> 2024.09.1+394
Date: Sun, 10 Nov 2024 22:57:46 +0000
Message-ID: <355089.patch.44e7a2ac3a62@nixpkgs.nixlore.dev>
In-Reply-To: <355089@nixpkgs.nixlore.dev>
References: <355089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355089/commits/44e7a2ac3a629a3b5abf107346de836a8407abeb
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix |   6 +-
 .../rstudio/ignore-etc-os-release.patch       | 154 ++++++++++++++----
 .../editors/rstudio/use-system-node.patch     |  30 ++--
 3 files changed, 136 insertions(+), 54 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index ff0c468fc509..0212ad05d12d 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -37,7 +37,7 @@
 
 let
   pname = "RStudio";
-  version = "2024.04.2+764";
+  version = "2024.09.1+394";
   RSTUDIO_VERSION_MAJOR = lib.versions.major version;
   RSTUDIO_VERSION_MINOR = lib.versions.minor version;
   RSTUDIO_VERSION_PATCH = lib.versions.patch version;
@@ -49,7 +49,7 @@ let
     owner = "rstudio";
     repo = "rstudio";
     rev = "v" + version;
-    hash = "sha256-j258eW1MYQrB6kkpjyolXdNuwQ3zSWv9so4q0QLsZuw=";
+    hash = "sha256-sHP9KKGlFJ4omgV29cf5rCdMs4SJxk9G186ZMSYBUPc=";
   };
 
   mathJaxSrc = fetchurl {
@@ -129,7 +129,7 @@ in
       ./r-location.patch
       ./clang-location.patch
       ./use-system-node.patch
-      ./fix-resources-path.patch
+    #  ./fix-resources-path.patch
       ./pandoc-nix-path.patch
       ./use-system-quarto.patch
       ./ignore-etc-os-release.patch
diff --git a/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch b/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
index 7c67edd16fcb..a474ce73bf13 100644
--- a/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
+++ b/pkgs/applications/editors/rstudio/ignore-etc-os-release.patch
@@ -1,10 +1,10 @@
-diff --git a/CMakeGlobals.txt b/CMakeGlobals.txt
-index 5f96ffb..3f15687 100644
---- a/CMakeGlobals.txt
-+++ b/CMakeGlobals.txt
-@@ -29,11 +29,6 @@ endif()
- get_filename_component(ROOT_SRC_DIR ${CMAKE_CURRENT_LIST_FILE} PATH)
- set(CMAKE_MODULE_PATH "${ROOT_SRC_DIR}/cmake/modules/")
+diff --git a/cmake/globals.cmake b/cmake/globals.cmake
+index e7df58a..7d208e4 100644
+--- a/cmake/globals.cmake
++++ b/cmake/globals.cmake
+@@ -23,11 +23,6 @@ if(UNIX AND NOT APPLE)
+    set(LINUX TRUE)
+ endif()
  
 -# read /etc/os-release
 -if(LINUX)
@@ -15,11 +15,10 @@ index 5f96ffb..3f15687 100644
  if ("$ENV{RSTUDIO_VERSION_MAJOR}" STREQUAL "")
    string(TIMESTAMP CPACK_PACKAGE_VERSION_MAJOR "%Y")
 diff --git a/cmake/modules/OsRelease.cmake b/cmake/modules/OsRelease.cmake
-deleted file mode 100644
-index 81a9e1f..0000000
+index 81a9e1f..8b13789 100644
 --- a/cmake/modules/OsRelease.cmake
-+++ /dev/null
-@@ -1,24 +0,0 @@
++++ b/cmake/modules/OsRelease.cmake
+@@ -1,24 +1 @@
 -#
 -# OsRelease.cmake
 -#
@@ -43,35 +42,120 @@ index 81a9e1f..0000000
 -	separate_arguments(VALUE UNIX_COMMAND "${VALUE}")
 -	set("OS_RELEASE_${KEY}" "${VALUE}" CACHE INTERNAL "/etc/os-release: ${KEY}")
 -endforeach()
+ 
+diff --git a/package/linux/.gitignore b/package/linux/.gitignore
+index 185956a..69d0c36 100644
+--- a/package/linux/.gitignore
++++ b/package/linux/.gitignore
+@@ -1,3 +1 @@
+-iterate*
+-cmake*
 -
++iterate*
+\ No newline at end of file
 diff --git a/package/linux/CMakeLists.txt b/package/linux/CMakeLists.txt
-index 5d5c35e..a94f8fc 100644
+index e8272ee..217f5b5 100644
 --- a/package/linux/CMakeLists.txt
 +++ b/package/linux/CMakeLists.txt
-@@ -16,7 +16,7 @@
- # configure cpack install location
- set(CPACK_SET_DESTDIR "ON")
- set(CPACK_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")
--message(STATUS "Packaging RStudio for ${OS_RELEASE_PRETTY_NAME}")
-+message(STATUS "Packaging RStudio for Nix")
- 
- # detect architecture (packaging platform specific)
- find_program(DPKG_EXECUTABLE dpkg)
-@@ -42,17 +42,6 @@ if(EXISTS "/etc/redhat-release")
-    endif()
+@@ -147,78 +147,6 @@ if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/CMakeOverlay.txt")
+    include(CMakeOverlay.txt)
  endif()
  
--# set libssl dependency
--if(OS_RELEASE_ID STREQUAL "ubuntu")
--  if(OS_RELEASE_VERSION_ID VERSION_GREATER_EQUAL "22.04")
--    set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl-dev")
--  else()
--    set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl1.0.0 | libssl1.0.2 | libssl1.1")
--  endif()
--else()
--  set(RSTUDIO_DEBIAN_DEPENDS_SSL "libssl-dev")
--endif()
+-# dynamically configured debian control scripts--process to temporary files
+-configure_file(${CMAKE_CURRENT_SOURCE_DIR}/debian-control/${DEBIAN_POSTINST}
+-               ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postinst)
+-configure_file(${CMAKE_CURRENT_SOURCE_DIR}/debian-control/${DEBIAN_POSTRM}
+-               ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postrm)
+-
+-# Lintian insists on 0755 permissions on postinst and postrm files, but by
+-# default CMake just copies the permissions set on the original (*.in) files,
+-# which can change when those files are created/altered by source control. We
+-# set 0755 manually on these files to avoid any dependencies on particular
+-# permissions bits on the source files.
+-file(COPY ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postinst
+-          ${CMAKE_CURRENT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/postrm
+-          DESTINATION ${CMAKE_CURRENT_BINARY_DIR}/debian-control
+-          FILE_PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ
+-          GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+-
+-set(CPACK_DEBIAN_PACKAGE_CONTROL_EXTRA "${CMAKE_CURRENT_BINARY_DIR}/debian-control/postinst;${CMAKE_CURRENT_BINARY_DIR}/debian-control/postrm")
+-
+-# dynamically configured rpm scripts (only works with cmake 2.8.1 or higher).
+-# alternatively you can get CPackRPM.cmake from the cmake tip and copy it into
+-# your local cmake modules directory -- this is what we currently do
+-configure_file(${CMAKE_CURRENT_SOURCE_DIR}/rpm-script/${RPM_POSTINST}
+-               ${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postinst.sh)
+-configure_file(${CMAKE_CURRENT_SOURCE_DIR}/rpm-script/${RPM_POSTRM}
+-               ${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postrm.sh)
 -
- # configuration specific
- if(RSTUDIO_SERVER)
+-set(CPACK_RPM_SPEC_INSTALL_POST "/bin/true")
+-set(CPACK_RPM_POST_INSTALL_SCRIPT_FILE "${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postinst.sh")
+-set(CPACK_RPM_POST_UNINSTALL_SCRIPT_FILE "${CMAKE_CURRENT_BINARY_DIR}/rpm-script/postrm.sh")
+-
+-# /usr and /usr/lib are already present in CPACK_RPM_EXCLUDE_FROM_AUTO_FILELIST,
+-# but some Linux distributions complain without this explicit suppression
+-set(CPACK_RPM_SPEC_MORE_DEFINE "%define ignore \#")
+-set(CPACK_RPM_USER_FILELIST
+-  "%ignore /usr"
+-  "%ignore /usr/lib")
+-
+-set(CPACK_RPM_EXCLUDE_FROM_AUTO_FILELIST_ADDITION
+-  "/usr/share/applications"
+-  "/usr/share/icons"
+-  "/usr/share/pixmaps"
+-  "/usr/share/mime/packages"
+-  "/usr/share/mime"
+-  "/usr/share/icons/hicolor"
+-  "/usr/share/icons/hicolor/16x16"
+-  "/usr/share/icons/hicolor/16x16/apps"
+-  "/usr/share/icons/hicolor/24x24/apps"
+-  "/usr/share/icons/hicolor/256x256/apps"
+-  "/usr/share/icons/hicolor/32x32/apps"
+-  "/usr/share/icons/hicolor/48x48/apps"
+-  "/usr/share/icons/hicolor/24x24"
+-  "/usr/share/icons/hicolor/256x256"
+-  "/usr/share/icons/hicolor/32x32"
+-  "/usr/share/icons/hicolor/48x48"
+-  "/usr/share/icons/hicolor"
+-  "/usr/share/icons/hicolor/16x16"
+-  "/usr/share/icons/hicolor/16x16/apps"
+-  "/usr/share/icons/hicolor/24x24/apps"
+-  "/usr/share/icons/hicolor/256x256/apps"
+-  "/usr/share/icons/hicolor/32x32/apps"
+-  "/usr/share/icons/hicolor/48x48/apps"
+-  "/usr/share/icons/hicolor/16x16/mimetypes"
+-  "/usr/share/icons/hicolor/24x24/mimetypes"
+-  "/usr/share/icons/hicolor/256x256/mimetypes"
+-  "/usr/share/icons/hicolor/32x32/mimetypes"
+-  "/usr/share/icons/hicolor/48x48/mimetypes"
+-  "/usr/share/icons/hicolor/24x24"
+-  "/usr/share/icons/hicolor/256x256"
+-  "/usr/share/icons/hicolor/32x32"
+-  "/usr/share/icons/hicolor/48x48")
+-
+ # package file name
+ if(DEFINED RSTUDIO_PACKAGE_FILE_NAME_OVERRIDE)
+   set(RSTUDIO_PACKAGE_FILE_NAME "${RSTUDIO_PACKAGE_FILE_NAME_OVERRIDE}")
+diff --git a/src/cpp/session/CMakeLists.txt b/src/cpp/session/CMakeLists.txt
+index d63daff..c46d75d 100644
+--- a/src/cpp/session/CMakeLists.txt
++++ b/src/cpp/session/CMakeLists.txt
+@@ -455,18 +455,6 @@ endforeach()
+ configure_file(${CMAKE_CURRENT_SOURCE_DIR}/../../../NOTICE
+                ${CMAKE_CURRENT_SOURCE_DIR}/resources COPYONLY)
  
+-# configure custom panmirror script into the resources directory
+-#
+-# On Linux and Windows builders, found in the tools directory, on Mac and dev
+-# environments found in the source tree.
+-set(RSTUDIO_PANMIRROR_SCRIPT ${CMAKE_CURRENT_SOURCE_DIR}/../../gwt/lib/quarto/packages/editor-server/src/resources/md-writer.lua)
+-if(NOT EXISTS "${RSTUDIO_PANMIRROR_SCRIPT}")
+-   set(RSTUDIO_PANMIRROR_SCRIPT ${RSTUDIO_TOOLS_ROOT}/../src/gwt/lib/quarto/packages/editor-server/src/resources/md-writer.lua)
+-endif()
+-file(MAKE_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/resources/panmirror-scripts)
+-configure_file(${RSTUDIO_PANMIRROR_SCRIPT}
+-               ${CMAKE_CURRENT_SOURCE_DIR}/resources/panmirror-scripts/ COPYONLY)
+-
+ # set include directories
+ include_directories(
+    include
diff --git a/pkgs/applications/editors/rstudio/use-system-node.patch b/pkgs/applications/editors/rstudio/use-system-node.patch
index 5e8b2170da10..5b84ba28d286 100644
--- a/pkgs/applications/editors/rstudio/use-system-node.patch
+++ b/pkgs/applications/editors/rstudio/use-system-node.patch
@@ -1,23 +1,23 @@
 diff --git a/src/cpp/conf/rsession-dev.conf b/src/cpp/conf/rsession-dev.conf
-index d18362b..98cdd4c 100644
+index ed82c50..e2cf020 100644
 --- a/src/cpp/conf/rsession-dev.conf
 +++ b/src/cpp/conf/rsession-dev.conf
-@@ -39,7 +39,7 @@ external-mathjax-path=${RSTUDIO_DEPENDENCIES_MATHJAX_DIR}
- external-pandoc-path=${RSTUDIO_DEPENDENCIES_PANDOC_DIR}
- external-quarto-path=${RSTUDIO_DEPENDENCIES_QUARTO_DIR}
+@@ -41,7 +41,7 @@ external-quarto-path=${RSTUDIO_DEPENDENCIES_QUARTO_DIR}
  external-libclang-path=${RSTUDIO_DEPENDENCIES_DIR}/common/libclang
--external-node-path=${RSTUDIO_DEPENDENCIES_DIR}/common/node/18.18.2/bin/node
+ 
+ # node version below should match RSTUDIO_INSTALLED_NODE_VERSION
+-external-node-path=${RSTUDIO_DEPENDENCIES_DIR}/common/node/20.15.1-patched/bin/node
 +external-node-path=@node@/bin/node
  
  # enable copilot
  copilot-enabled=1
 diff --git a/src/gwt/build.xml b/src/gwt/build.xml
-index 033d605..f1ee63d 100644
+index 34f3fc3..b7c47eb 100644
 --- a/src/gwt/build.xml
 +++ b/src/gwt/build.xml
 @@ -87,29 +87,7 @@
     <!-- ensure version matches RSTUDIO_NODE_VERSION -->
-    <property name="node.version" value="18.18.2"/>
+    <property name="node.version" value="20.14.0"/>
     <property name="node.dir" value="../../dependencies/common/node/${node.version}"/>
 -   <!-- use yarn from system but will prefer yarn from dependencies if available -->
 -   <condition property="yarn.bin" value="yarn">
@@ -43,14 +43,13 @@ index 033d605..f1ee63d 100644
 -      value="c:\rstudio-tools\dependencies\common\node\${node.version}\node_modules\yarn\bin\yarn.cmd"
 -      file="c:\rstudio-tools\dependencies\common\node\${node.version}\node_modules\yarn\bin\yarn.cmd"/>
 +   <property name="node.bin" value="@node@/bin/node"/>
-
+ 
     <property name="panmirror.dir" value="./lib/quarto/apps/panmirror"/>
     <property name="panmirror.build.dir" value="./www/js/panmirror"/>
-@@ -133,28 +111,11 @@
-             <isset property="panmirror.minify" />
+@@ -134,27 +112,11 @@
           </not>
        </condition>
--
+ 
 -      <echo message="yarn location: ${yarn.bin}"/>
 -      <echo message="panmirror location: ${panmirror.dir}"/>
 -      <echo message="panmirror minify: ${panmirror.minify}"/>
@@ -68,14 +67,13 @@ index 033d605..f1ee63d 100644
 -         <arg value="--sourcemap"/>
 -         <arg value="true"/>
 -         <env key="PANMIRROR_OUTDIR" value="dist-rstudio"/>
-+     <exec executable="${node.bin}" dir="${panmirror.dir}" spawn="${panmirror.spawn}">
-+          <arg value="fuse"/>
-+          <arg value="${panmirror.target}"/>
++      <exec executable="${node.bin}" dir="${panmirror.dir}" spawn="${panmirror.spawn}">
++         <arg value="fuse"/>
++         <arg value="${panmirror.target}"/>
        </exec>
 -      <copy todir="${panmirror.build.dir}">
 -         <fileset dir="${panmirror.dir}/dist-rstudio"/>
 -      </copy>
     </target>
-
+ 
     <target name="javac" description="Compile java source">
-    
