From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Thu, 20 Feb 2025 20:42:37 +0000
Message-ID: <362637.c2672635266@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2672635266
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`out` is indeed not there:

```
macbruno@MacBookAir desktop % pwd
/tmp/nix-build-RStudio-2024.04.2+764.drv-0/source/src/node/desktop
macbruno@MacBookAir desktop % ls -la
total 1429712
drwxr-xr-x@  35 _nixbld1  nixbld       1120 20 Feb 21:28 .
drwxr-xr-x@   6 _nixbld1  nixbld        192 20 Feb 21:28 ..
-rw-r--r--@   1 _nixbld1  nixbld        150  1 Jan  1970 .eslintignore
-rw-r--r--@   1 _nixbld1  nixbld       1887  1 Jan  1970 .eslintrc.js
-rw-r--r--@   1 _nixbld1  nixbld       2264  1 Jan  1970 .gitignore
-rw-r--r--@   1 _nixbld1  nixbld         81  1 Jan  1970 .lintstagedrc
-rw-r--r--@   1 _nixbld1  nixbld        106  1 Jan  1970 .prettierrc
drwxr-xr-x@   4 _nixbld1  nixbld        128  1 Jan  1970 .vscode
-rw-r--r--@   1 _nixbld1  nixbld      10625 20 Feb 21:28 CMakeLists.txt
-rw-r--r--@   1 _nixbld1  nixbld      10511 20 Feb 21:28 Info.plist
-rw-r--r--@   1 _nixbld1  nixbld      10604  1 Jan  1970 Info.plist.in
-rw-r--r--@   1 _nixbld1  nixbld       3161  1 Jan  1970 NEWS-electron.md
-rw-r--r--@   1 _nixbld1  nixbld       1447  1 Jan  1970 README.md
drwxr-xr-x@   3 _nixbld1  nixbld         96 20 Feb 21:28 bin
-rw-r--r--@   1 _nixbld1  nixbld       1659  1 Jan  1970 binding.gyp
drwxr-xr-x@  11 _nixbld1  nixbld        352 20 Feb 21:28 build
drwxr-xr-x@   6 _nixbld1  nixbld        192  1 Jan  1970 docs
drwxr-xr-x@   3 _nixbld1  nixbld         96 20 Feb 21:28 electron-headers
-rw-r--r--@   1 _nixbld1  nixbld  731366755 20 Feb 21:28 electron.zip
-rw-r--r--@   1 _nixbld1  nixbld        817  1 Jan  1970 envvars.bat
-rwxr-xr-x@   1 _nixbld1  nixbld        307  1 Jan  1970 envvars.sh
-rw-r--r--@   1 _nixbld1  nixbld       2285  1 Jan  1970 forge.config.js
drwxr-xr-x@ 807 _nixbld1  nixbld      25824 20 Feb 21:27 node_modules
-rw-r--r--@   1 _nixbld1  nixbld     530428 20 Feb 21:27 package-lock.json
-rw-r--r--@   1 _nixbld1  nixbld       3129 20 Feb 21:28 package.json
drwxr-xr-x@   6 _nixbld1  nixbld        192  1 Jan  1970 resources
-rw-r--r--@   1 _nixbld1  nixbld       2052  1 Jan  1970 rstudio-backtrace.sh.in
drwxr-xr-x@   8 _nixbld1  nixbld        256  1 Jan  1970 scripts
drwxr-xr-x@  11 _nixbld1  nixbld        352 20 Feb 21:28 src
drwxr-xr-x@   3 _nixbld1  nixbld         96  1 Jan  1970 test
-rw-r--r--@   1 _nixbld1  nixbld        549  1 Jan  1970 tsconfig.json
-rw-r--r--@   1 _nixbld1  nixbld        717  1 Jan  1970 webpack.main.config.js
-rw-r--r--@   1 _nixbld1  nixbld        419  1 Jan  1970 webpack.plugins.js
-rw-r--r--@   1 _nixbld1  nixbld        660  1 Jan  1970 webpack.renderer.config.js
-rw-r--r--@   1 _nixbld1  nixbld        804  1 Jan  1970 webpack.rules.js
```

there’s also no CMakeFiles folder, but there’s this file:

```
macbruno@MacBookAir desktop % cat CMakeLists.txt
#
# CMakeLists.txt
#
# Copyright (C) 2022 by Posit Software, PBC
#
# Unless you have received this program directly from Posit Software pursuant
# to the terms of a commercial license agreement with Posit Software, then
# this program is licensed to you under the terms of version 3 of the
# GNU Affero General Public License. This program is distributed WITHOUT
# ANY EXPRESS OR IMPLIED WARRANTY, INCLUDING THOSE OF NON-INFRINGEMENT,
# MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. Please refer to the
# AGPL (http://www.gnu.org/licenses/agpl-3.0.txt) for more details.
#
#

cmake_minimum_required(VERSION 3.6.3)
project(ELECTRON_DESKTOP)

if (LINUX)

   # add rstudio icon to root (so people installing from source or tar.gz can find it
   install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/resources/freedesktop/icons/48x48/rstudio.png
         DESTINATION ${RSTUDIO_INSTALL_SUPPORTING})

   # install configured backtrace utility on linux
   configure_file(${CMAKE_CURRENT_SOURCE_DIR}/rstudio-backtrace.sh.in
                  ${CMAKE_CURRENT_BINARY_DIR}/rstudio-backtrace.sh)
   install(PROGRAMS ${CMAKE_CURRENT_BINARY_DIR}/rstudio-backtrace.sh
                  DESTINATION ${RSTUDIO_INSTALL_BIN})
endif()


# install desktop integration files on linux
if(RSTUDIO_INSTALL_FREEDESKTOP)

   # define freedesktop dirs
   set(RSTUDIO_FREEDESKTOP_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/resources/freedesktop)
   set(RSTUDIO_FREEDESKTOP_BINARY_DIR ${CMAKE_CURRENT_BINARY_DIR}/resources/freedesktop)

   # desktop file (dynamically configured with paths)
   configure_file (${RSTUDIO_FREEDESKTOP_SOURCE_DIR}/rstudio.desktop.in
                  ${RSTUDIO_FREEDESKTOP_BINARY_DIR}/rstudio.desktop)
   install(FILES ${RSTUDIO_FREEDESKTOP_BINARY_DIR}/rstudio.desktop
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/applications)

   # mime types
   install(FILES ${RSTUDIO_FREEDESKTOP_SOURCE_DIR}/rstudio.xml
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/mime/packages)

   # define icon dirs
   set(RSTUDIO_ICONS_16 ${RSTUDIO_FREEDESKTOP_SOURCE_DIR}/icons/16x16)
   set(RSTUDIO_ICONS_24 ${RSTUDIO_FREEDESKTOP_SOURCE_DIR}/icons/24x24)
   set(RSTUDIO_ICONS_32 ${RSTUDIO_FREEDESKTOP_SOURCE_DIR}/icons/32x32)
   set(RSTUDIO_ICONS_48 ${RSTUDIO_FREEDESKTOP_SOURCE_DIR}/icons/48x48)
   set(RSTUDIO_ICONS_256 ${RSTUDIO_FREEDESKTOP_SOURCE_DIR}/icons/256x256)

   # application icon
   install(FILES ${RSTUDIO_ICONS_32}/rstudio.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/pixmaps)
   install(FILES ${RSTUDIO_ICONS_16}/rstudio.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/16x16/apps)
   install(FILES ${RSTUDIO_ICONS_24}/rstudio.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/24x24/apps)
   install(FILES ${RSTUDIO_ICONS_32}/rstudio.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/32x32/apps)
   install(FILES ${RSTUDIO_ICONS_48}/rstudio.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/48x48/apps)
   install(FILES ${RSTUDIO_ICONS_256}/rstudio.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/256x256/apps)

   # .RData icon
   install(FILES ${RSTUDIO_ICONS_16}/application-x-r-data.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/16x16/mimetypes)
   install(FILES ${RSTUDIO_ICONS_24}/application-x-r-data.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/24x24/mimetypes)
   install(FILES ${RSTUDIO_ICONS_32}/application-x-r-data.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/32x32/mimetypes)
   install(FILES ${RSTUDIO_ICONS_48}/application-x-r-data.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/48x48/mimetypes)
   install(FILES ${RSTUDIO_ICONS_256}/application-x-r-data.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/256x256/mimetypes)

   # .Rproj icon
   install(FILES ${RSTUDIO_ICONS_16}/application-x-r-project.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/16x16/mimetypes)
   install(FILES ${RSTUDIO_ICONS_24}/application-x-r-project.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/24x24/mimetypes)
   install(FILES ${RSTUDIO_ICONS_32}/application-x-r-project.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/32x32/mimetypes)
   install(FILES ${RSTUDIO_ICONS_48}/application-x-r-project.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/48x48/mimetypes)
   install(FILES ${RSTUDIO_ICONS_256}/application-x-r-project.png
         DESTINATION /nix/store/pawrc2qjsxpxm6h3s60rx9n96fp18bc6-RStudio-2024.04.2+764/share/icons/hicolor/256x256/mimetypes)
endif()

if(APPLE)
   file(GLOB MAC_FILE_TYPE_ICONS ${CMAKE_CURRENT_SOURCE_DIR}/resources/icons/*.icns)
   install(FILES ${MAC_FILE_TYPE_ICONS} DESTINATION ${RSTUDIO_INSTALL_BIN}/../..)
endif()

# Configure into the source directory during builds. This will
# leave a modified file in the source tree. This is OK in our
# build environment since we start with a clean repo for each
# build but will be mildly annoying on a dev machine when using
# make-package (typically only done while working ON make-package).
configure_file (${CMAKE_CURRENT_SOURCE_DIR}/src/main/build-info.ts.in
                ${CMAKE_CURRENT_SOURCE_DIR}/src/main/build-info.ts)

# defines NODEJS, NODEJS_PATH
include("${CMAKE_CURRENT_LIST_DIR}/../CMakeNodeTools.txt")

# ensure node is on the path
if (NOT WIN32)
   set(MODIFIED_PATH "${NODEJS_PATH}:$ENV{PATH}")
endif()

set(ELECTRON_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}" CACHE INTERNAL "")
if (APPLE)
   # configure Info.plist
   configure_file (${CMAKE_CURRENT_SOURCE_DIR}/Info.plist.in
      ${CMAKE_CURRENT_SOURCE_DIR}/Info.plist)
endif()

if (false)
   # copy sources to build directory. note that the build directory cannot
   # be the "true" CMake directory as some files are resolved relative to
   # the desktop project's relative path in the application structure
   set(ELECTRON_BUILD_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../desktop-build-${UNAME_M}" CACHE INTERNAL "")
   file(REMOVE_RECURSE "${ELECTRON_BUILD_DIR}")
   file(MAKE_DIRECTORY "${ELECTRON_BUILD_DIR}")
   file(
      COPY "${CMAKE_CURRENT_SOURCE_DIR}/"
      DESTINATION "${ELECTRON_BUILD_DIR}/"
      REGEX "/.webpack$" EXCLUDE
      REGEX "/build$" EXCLUDE
      REGEX "/bin$" EXCLUDE
      REGEX "/out$" EXCLUDE
      REGEX "/node_modules$" EXCLUDE)
else()
   set(ELECTRON_BUILD_DIR "${ELECTRON_SOURCE_DIR}" CACHE INTERNAL "")
endif()

# define source dependencies
file(GLOB_RECURSE DESKTOP_SOURCES CONFIGURE_DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/src/*.ts")
list(APPEND DESKTOP_SOURCES package.json forge.config.js)

# define custom command for building RStudio with Electron
# note that OUTPUT tells CMake that this command should be used
# if that output does not exist and needs to be created
if (WIN32)

   add_custom_command(
      OUTPUT "${ELECTRON_BUILD_DIR}/out"
      DEPENDS "${DESKTOP_SOURCES}"
      COMMENT "Building desktop (Electron ${UNAME_M})"
      WORKING_DIRECTORY "${ELECTRON_BUILD_DIR}"
      COMMAND ${NPM} run package
   )

else()

   add_custom_command(
      OUTPUT "${ELECTRON_BUILD_DIR}/out"
      DEPENDS "${DESKTOP_SOURCES}"
      COMMENT "Building desktop (Electron ${UNAME_M})"
      WORKING_DIRECTORY "${ELECTRON_BUILD_DIR}"
      COMMAND
         ${CMAKE_COMMAND} -E env
         "PATH=${MODIFIED_PATH}"
         "MAKEFLAGS="
         ${NPM} run package
   )

endif()


# define custom command for fixing up Electron fuses post-hoc
if (WIN32)

   add_custom_command(
      OUTPUT "${ELECTRON_BUILD_DIR}/out/fuses"
      DEPENDS "${DESKTOP_SOURCES}"
      COMMENT "Setting Electron fuses"
      WORKING_DIRECTORY "${ELECTRON_BUILD_DIR}"
      COMMAND ${NPM} run install-fuses
   )

else()

   add_custom_command(
      OUTPUT "${ELECTRON_BUILD_DIR}/out/fuses"
      DEPENDS "${DESKTOP_SOURCES}"
      COMMENT "Setting Electron fuses"
      WORKING_DIRECTORY "${ELECTRON_BUILD_DIR}"
      COMMAND
         ${CMAKE_COMMAND} -E env
         "PATH=${MODIFIED_PATH}"
         "MAKEFLAGS="
         ${NPM} run install-fuses
   )

endif()

# define a target, indicating that building this target
# requires that aforementioned OUTPUT file
# (this effectively "links" this target with that command)
add_custom_target(electron ALL)
add_custom_target(electron_fuses DEPENDS "${ELECTRON_BUILD_DIR}/out/fuses")
add_custom_target(electron_build DEPENDS "${ELECTRON_BUILD_DIR}/out")

# add target dependencies, so we don't build too many things at once
add_dependencies(electron electron_fuses)
add_dependencies(electron_fuses electron_build)
add_dependencies(electron_build rsession diagnostics)
if(TARGET gwt_build)
   add_dependencies(electron_build gwt_build)
endif()

# install binary (except on macOS, which uses a different approach for bundling Electron due
# to additional steps related to creation of a Universal x64/M1 image)
if(WIN32)

   install(
      DIRECTORY "${ELECTRON_BUILD_DIR}/out/RStudio-win32-x64/"
      DESTINATION "${RSTUDIO_INSTALL_ELECTRON}")

   # install system components as well
   set(CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS_SKIP TRUE)
   set(CMAKE_INSTALL_UCRT_LIBRARIES TRUE)
   include(InstallRequiredSystemLibraries)
   install(
         PROGRAMS ${CMAKE_INSTALL_SYSTEM_RUNTIME_LIBS}
         DESTINATION "${RSTUDIO_INSTALL_BIN}")

elseif(LINUX OR APPLE)

   if(UNAME_M STREQUAL aarch64)
      set(ELECTRON_ARCH arm64)
   else()
      set(ELECTRON_ARCH x64)
   endif()
   if(APPLE)
      set(ELECTRON_PLATFORM darwin)
   else()
      set(ELECTRON_PLATFORM linux)
   endif()

   install(
      DIRECTORY "${ELECTRON_BUILD_DIR}/out/RStudio-${ELECTRON_PLATFORM}-${ELECTRON_ARCH}/"
      DIRECTORY_PERMISSIONS
      OWNER_READ OWNER_WRITE OWNER_EXECUTE
      GROUP_READ GROUP_EXECUTE
      WORLD_READ WORLD_EXECUTE
      DESTINATION "${RSTUDIO_INSTALL_ELECTRON}"
      USE_SOURCE_PERMISSIONS
   )

endif()
```
