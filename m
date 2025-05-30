From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/74] qgroundcontrol: rewrite GStreamer discovery patch, drop obsolete gstqml6gl un-vendoring, skip SDK bundling
Date: Fri, 30 May 2025 06:59:59 +0000
Message-ID: <412266.patch.70a82b021672@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/70a82b021672512cec2e76193eb9487e2e35391e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrite use-nixpkgs-gstreamer-root.patch for v5.1.5's new cmake/GStreamer/
subsystem: patches cmake/GStreamer/platform/Linux.cmake's
_qgc_discover_linux_sdk() to derive paths via pkg_check_modules/
pkg_get_variable of gstreamer-1.0 instead of FHS-root guessing, since
nixpkgs splits gstreamer/gst-plugins-*/gst-libav into separate store
paths with no single root to guess.

gstqml6gl - the vendored Qt6 GL video sink plugin use-nixpkgs-gst-qt6-
sources.patch and no-static-qml6-plugin.patch dealt with - has been
removed entirely upstream as of v5.1.5 (gst-plugins-good's own meson
build already produces the real plugin), so both patches (and the
prePatch rm -rf that un-vendored it) are dropped.

Also add skip-gstreamer-sdk-install.patch: gstreamer_install_platform_sdk()
bundles the discovered GStreamer's plugins into the install prefix and
verifies the bundle is complete, a model built for upstream's own
self-contained packaging that can't work against nixpkgs' split gst_all_1
outputs. Guard it behind a new QGC_GST_SKIP_SDK_INSTALL option;
GST_PLUGIN_SYSTEM_PATH_1_0 already makes every plugin discoverable at
runtime without copying anything into $out.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../no-static-qml6-plugin.patch               |  23 ---
 .../skip-gstreamer-sdk-install.patch          |  27 +++
 .../use-nixpkgs-gst-qt6-sources.patch         | 174 ------------------
 .../use-nixpkgs-gstreamer-root.patch          | 117 +++++++++---
 4 files changed, 115 insertions(+), 226 deletions(-)
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/skip-gstreamer-sdk-install.patch
 delete mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch b/pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch
deleted file mode 100644
index 5843a9202043..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc b/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc
-index 1111111..2222222 100644
---- a/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc
-+++ b/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc
-@@ -42,7 +42,6 @@
- GST_PLUGIN_STATIC_DECLARE(opengl);
- GST_PLUGIN_STATIC_DECLARE(openh264);
- GST_PLUGIN_STATIC_DECLARE(playback);
--GST_PLUGIN_STATIC_DECLARE(qml6);
- GST_PLUGIN_STATIC_DECLARE(qsv);
- GST_PLUGIN_STATIC_DECLARE(rtp);
- GST_PLUGIN_STATIC_DECLARE(rtpmanager);
-@@ -120,10 +119,6 @@
-     #endif
- #endif
- 
--// #if !defined(GST_PLUGIN_qml6_FOUND) && defined(QGC_GST_STATIC_BUILD)
--    GST_PLUGIN_STATIC_REGISTER(qml6);
--// #endif
--
-     GST_PLUGIN_STATIC_REGISTER(qgc);
- }
- 
diff --git a/pkgs/by-name/qg/qgroundcontrol/skip-gstreamer-sdk-install.patch b/pkgs/by-name/qg/qgroundcontrol/skip-gstreamer-sdk-install.patch
new file mode 100644
index 000000000000..994560c45db3
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/skip-gstreamer-sdk-install.patch
@@ -0,0 +1,27 @@
+diff --git a/src/VideoManager/VideoReceiver/GStreamer/CMakeLists.txt b/src/VideoManager/VideoReceiver/GStreamer/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/VideoManager/VideoReceiver/GStreamer/CMakeLists.txt
++++ b/src/VideoManager/VideoReceiver/GStreamer/CMakeLists.txt
+@@ -193,4 +193,21 @@
+         BUILD_RPATH "${GSTREAMER_LIB_PATH}")
+ endif()
+ 
+-gstreamer_install_platform_sdk(${CMAKE_PROJECT_NAME})
++# This bundles the discovered GStreamer's plugins into the install prefix and
++# then verifies that bundle is complete enough to run any pipeline - a model
++# built for upstream's own self-contained AppImage packaging (see
++# no-appimage-in-install.patch for the same reasoning applied to
++# cmake/Install.cmake's Qt QML vendoring/AppImage steps). It assumes a single
++# GSTREAMER_PLUGIN_PATH directory holds every plugin QGC needs; nixpkgs splits
++# gstreamer/gst-plugins-base/gst-plugins-good/gst-plugins-bad/gst-libav into
++# separate store paths, so our discovery macro (platform/Linux.cmake) can only
++# point that variable at gstreamer core's own plugin dir, and this verifier
++# would then fail the build over plugins (isomp4, playback, rtp, ...) that are
++# real and loadable at runtime - just from a different buildInput's store
++# path, found via GST_PLUGIN_SYSTEM_PATH_1_0 (wired up in postInstall via
++# qtWrapperArgs), not this one directory. Nothing needs to be copied into
++# $out at all: that env var already makes every plugin in every gst_all_1
++# buildInput discoverable at runtime.
++if(NOT QGC_GST_SKIP_SDK_INSTALL)
++    gstreamer_install_platform_sdk(${CMAKE_PROJECT_NAME})
++endif()
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch
deleted file mode 100644
index da2e6e4b3033..000000000000
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch
+++ /dev/null
@@ -1,174 +0,0 @@
-diff --git a/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt b/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt
-index 1111111..2222222 100644
---- a/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt
-+++ b/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt
-@@ -1,159 +1,10 @@
--qt_add_library(gstqml6gl STATIC)
--
--if(MACOS)
--    # Using FindGStreamer.cmake is currently bypassed on MACOS since it doesn't work
--    # So for now we hack in a simple hardwired setup which does work
--    find_library(GSTREAMER_FRAMEWORK GStreamer)
--    set(GST_PLUGINS_VERSION 1.24.12)
--    set(GSTREAMER_FRAMEWORK_PATH "/Library/Frameworks/GStreamer.framework")
--    if(NOT EXISTS "${GSTREAMER_FRAMEWORK_PATH}")
--        message(FATAL_ERROR "GStreamer.framework not found at ${GSTREAMER_FRAMEWORK_PATH}. Install GStreamer using tools/setup/install-dependencies-osx.sh script")
--    endif()
--    target_link_libraries(gstqml6gl PUBLIC "$<LINK_LIBRARY:FRAMEWORK,${GSTREAMER_FRAMEWORK_PATH}>")
--    target_include_directories(gstqml6gl PUBLIC "${GSTREAMER_FRAMEWORK_PATH}/Headers")
--else()
--    target_link_libraries(gstqml6gl PUBLIC GStreamer::GStreamer)
--endif()
--
--# if(GST_PLUGIN_qml6_FOUND)
--#     # Don't Download & Build if gstreamer1.0-qt6 gstqml6 was found
--#     return()
--# endif()
--
--################################################################################
--
--if(GStreamer_VERSION VERSION_GREATER_EQUAL 1.22)
--    # Use Latest Revisions for each minor version: 1.20.7, 1.22.12, 1.24.12, 1.26.1
--    string(REPLACE "." ";" GST_VERSION_LIST ${GStreamer_VERSION})
--    list(GET GST_VERSION_LIST 0 GST_VERSION_MAJOR)
--    list(GET GST_VERSION_LIST 1 GST_VERSION_MINOR)
--    list(GET GST_VERSION_LIST 2 GST_VERSION_PATCH)
--
--    if(GST_VERSION_MINOR EQUAL 20)
--        set(GST_VERSION_PATCH 7)
--    elseif(GST_VERSION_MINOR EQUAL 22)
--        set(GST_VERSION_PATCH 12)
--    elseif(GST_VERSION_MINOR EQUAL 24)
--        set(GST_VERSION_PATCH 12)
--    elseif(GST_VERSION_MINOR EQUAL 26)
--        set(GST_VERSION_PATCH 1)
--    endif()
--
--    set(GST_PLUGINS_VERSION ${GST_VERSION_MAJOR}.${GST_VERSION_MINOR}.${GST_VERSION_PATCH})
--
--    # URL_HASH https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${GST_PLUGINS_VERSION}.tar.xz.sha256sum
--    CPMAddPackage(
--        NAME gstreamer_good_plugins
--        VERSION ${GST_PLUGINS_VERSION}
--        # URL https://gitlab.freedesktop.org/gstreamer/gstreamer/-/archive/${GST_PLUGINS_VERSION}/gstreamer-${GST_PLUGINS_VERSION}.zip?path=subprojects/gst-plugins-good/ext/qt6
--        URL https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${GST_PLUGINS_VERSION}.tar.xz
--    )
--    set(QGC_GST_QT6_PLUGIN_PATH "${gstreamer_good_plugins_SOURCE_DIR}/ext/qt6")
--else()
--    set(QGC_GST_QT6_PLUGIN_PATH "${CMAKE_CURRENT_SOURCE_DIR}/qt6")
--endif()
--
--################################################################################
--
--file(READ ${QGC_GST_QT6_PLUGIN_PATH}/qt6glitem.h FILE_CONTENTS)
--string(FIND "${FILE_CONTENTS}" "#include <QtQuick/QQuickWindow>" GST_FIX_INCLUDES)
--if(GST_FIX_INCLUDES EQUAL -1)
--    string(REPLACE "#include <QtGui/QOpenGLFunctions>" "#include <QtGui/QOpenGLFunctions>\n#include <QtQuick/QQuickWindow>" FILE_CONTENTS "${FILE_CONTENTS}")
--    file(WRITE ${QGC_GST_QT6_PLUGIN_PATH}/qt6glitem.h "${FILE_CONTENTS}")
--endif()
--
--################################################################################
--
--file(GLOB gstqml6gl_SRCS
--    ${QGC_GST_QT6_PLUGIN_PATH}/*.cc
--    ${QGC_GST_QT6_PLUGIN_PATH}/*.h
--)
--target_sources(gstqml6gl PRIVATE ${gstqml6gl_SRCS})
--
--target_link_libraries(gstqml6gl
--    PRIVATE
--        Qt6::Core
--        Qt6::Gui
--        Qt6::GuiPrivate
--        Qt6::Qml
--        Qt6::Quick
--)
--
--target_include_directories(gstqml6gl PUBLIC ${QGC_GST_QT6_PLUGIN_PATH})
--
--################################################################################
--
--if(EXISTS "${QGC_GST_QT6_PLUGIN_PATH}/resources.qrc")
--    find_package(Qt6 REQUIRED COMPONENTS ShaderTools)
--
--    set(SHADERS
--        "${QGC_GST_QT6_PLUGIN_PATH}/vertex.vert"
--        "${QGC_GST_QT6_PLUGIN_PATH}/YUV_TRIPLANAR.frag"
--        "${QGC_GST_QT6_PLUGIN_PATH}/RGBA.frag"
--    )
--
--    set(OUTPUTS
--        vertex.vert.qsb
--        YUV_TRIPLANAR.frag.qsb
--        RGBA.frag.qsb
--    )
--
--    if(EXISTS "${QGC_GST_QT6_PLUGIN_PATH}/YUV_BIPLANAR.frag")
--        LIST(APPEND SHADERS "${QGC_GST_QT6_PLUGIN_PATH}/YUV_BIPLANAR.frag")
--        LIST(APPEND OUTPUTS "YUV_BIPLANAR.frag.qsb")
--    endif()
--
--    qt6_add_shaders(gstqml6gl "gstqml6gl_shaders"
--        PREFIX "/org/freedesktop/gstreamer/qml6"
--        GLSL "100 es,120,330"
--        OUTPUT_TARGETS gstqml6gl_shaders
--        FILES ${SHADERS}
--        OUTPUTS ${OUTPUTS}
--        BATCHABLE
--    )
--
--    # if(EXISTS "${QGC_GST_QT6_PLUGIN_PATH}/RGBA_gles.frag")
--    #     set(RGBA_SHADER_EXTERNAL "${CMAKE_CURRENT_BINARY_DIR}/.qsb/_RGBA.frag.qsb")
--    #     file(COPY_FILE "${CMAKE_CURRENT_BINARY_DIR}/.qsb/RGBA.frag.qsb" "${RGBA_SHADER_EXTERNAL}")
--    #     qt6_add_shaders(gstqml6gl "gstqml6gl_shaders1"
--    #         PREFIX "/org/freedesktop/gstreamer/qml6"
--    #         OUTPUT_TARGETS gstqml6gl_shaders1
--    #         FILES "${RGBA_SHADER_EXTERNAL}@glsl,100es,${QGC_GST_QT6_PLUGIN_PATH}/RGBA_gles.frag"
--    #         OUTPUTS "RGBA.frag.qsb.external"
--    #     )
--    # endif()
--endif()
--
--################################################################################
--
--if(GStreamer_GlX11_FOUND)
--    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_X11)
--endif()
--
--if(GStreamer_GlEgl_FOUND)
--    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_EGLFS)
--endif()
--
--if(GStreamer_GlWayland_FOUND)
--    find_package(Qt6 COMPONENTS WaylandClient)
--    if(TARGET Qt6::WaylandClient)
--        target_link_libraries(gstqml6gl PUBLIC Qt6::WaylandClient)
--    endif()
--    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_WAYLAND)
--endif()
--
--if(ANDROID)
--    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_ANDROID)
--elseif(WIN32)
--    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_WIN32)
--elseif(MACOS)
--    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_MAC)
--elseif(IOS)
--    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_IOS)
--endif()
--
--target_compile_definitions(gstqml6gl
--    PRIVATE
--        HAVE_QT_QPA_HEADER
--        QT_QPA_HEADER=<QtGui/qpa/qplatformnativeinterface.h>
--)
-+# Upstream vendors ext/qt6 from a gst-plugins-good release (or a local copy
-+# of the same sources, removed by our prePatch) and statically links+
-+# registers it as the qml6 GStreamer plugin. We build gst-plugins-good with
-+# Qt6 support instead, which already produces and installs the real
-+# libgstqml6.so; GStreamer's own plugin scanner finds it dynamically via
-+# GST_PLUGIN_SYSTEM_PATH (wired up for every gst_all_1 buildInput) at
-+# runtime, so nothing needs to be compiled here - this target only needs to
-+# exist for `if(TARGET gstqml6gl)` in the parent CMakeLists.txt.
-+qt_add_library(gstqml6gl INTERFACE)
-+target_link_libraries(gstqml6gl INTERFACE GStreamer::GStreamer)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch
index a257238dc4d9..8f8159329b59 100644
--- a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch
@@ -1,34 +1,93 @@
-diff --git a/cmake/find-modules/FindGStreamer.cmake b/cmake/find-modules/FindGStreamer.cmake
+diff --git a/cmake/GStreamer/platform/Linux.cmake b/cmake/GStreamer/platform/Linux.cmake
 index 1111111..2222222 100644
---- a/cmake/find-modules/FindGStreamer.cmake
-+++ b/cmake/find-modules/FindGStreamer.cmake
-@@ -36,9 +36,28 @@
+--- a/cmake/GStreamer/platform/Linux.cmake
++++ b/cmake/GStreamer/platform/Linux.cmake
+@@ -1,59 +1,41 @@
+ # Linux GStreamer SDK discovery — invoked by Orchestrator.cmake.
  
- ################################################################################
+ macro(_qgc_discover_linux_sdk)
+-    if(NOT DEFINED GStreamer_ROOT_DIR)
+-        if(CMAKE_SYSROOT)
+-            set(GStreamer_ROOT_DIR "${CMAKE_SYSROOT}/usr")
+-        else()
+-            set(GStreamer_ROOT_DIR "/usr")
+-        endif()
+-    endif()
+-
+-    # Candidate multiarch triplets: explicit CMAKE_LIBRARY_ARCHITECTURE first, then
+-    # any lib/<triplet> that actually contains gstreamer-1.0 (handles musl,
+-    # arm-linux-gnueabihf, and non-Debian layouts where the triplet is unset).
+-    set(_gst_linux_triplet_candidates)
+-    if(CMAKE_LIBRARY_ARCHITECTURE)
+-        list(APPEND _gst_linux_triplet_candidates "${CMAKE_LIBRARY_ARCHITECTURE}")
+-    endif()
+-    list(APPEND _gst_linux_triplet_candidates "${CMAKE_SYSTEM_PROCESSOR}-linux-gnu")
+-    # musl sysroots use a -linux-musl triplet and often leave CMAKE_LIBRARY_ARCHITECTURE unset.
+-    list(APPEND _gst_linux_triplet_candidates "${CMAKE_SYSTEM_PROCESSOR}-linux-musl")
+-    file(GLOB _gst_linux_multiarch_dirs LIST_DIRECTORIES true "${GStreamer_ROOT_DIR}/lib/*-linux-*")
+-    foreach(_d IN LISTS _gst_linux_multiarch_dirs)
+-        cmake_path(GET _d FILENAME _d_name)
+-        list(APPEND _gst_linux_triplet_candidates "${_d_name}")
+-    endforeach()
+-    list(REMOVE_DUPLICATES _gst_linux_triplet_candidates)
++    # Nix (and most distro package managers) installs GStreamer's core,
++    # gst-plugins-*, gst-libav, etc. each into their own separate prefix, with
++    # no single /usr-style root containing a unified lib/<triplet>/gstreamer-1.0
++    # tree - so don't guess at a filesystem root at all. Ask pkg-config (already
++    # pointed at every installed component via PKG_CONFIG_PATH - that's how the
++    # per-component pkg_check_modules calls in FindGStreamer.cmake resolve
++    # gst-plugins-base/good/bad/libav et al. later) where the core module
++    # itself actually lives, and derive the root/lib/include paths from that.
++    find_package(PkgConfig REQUIRED QUIET)
++    pkg_check_modules(_qgc_gst_core_probe REQUIRED QUIET "gstreamer-1.0>=${GStreamer_FIND_VERSION}")
  
-+# Prefer plain pkg-config discovery - what GStreamer itself ships .pc files
-+# for - over guessing a platform-specific installation root. This is how any
-+# system with GStreamer's pkg-config files already on PKG_CONFIG_PATH (as
-+# nixpkgs, and most Linux package managers, ensure for their dependencies)
-+# actually finds it; the per-platform root-dir guessing below only runs as a
-+# fallback for setups where that isn't the case (e.g. Windows, or the
-+# prebuilt SDKs fetched for Android/iOS).
-+find_package(PkgConfig QUIET)
-+if(PKG_CONFIG_FOUND)
-+    pkg_check_modules(QGC_GSTREAMER_PROBE QUIET gstreamer-1.0>=${GStreamer_FIND_VERSION})
-+endif()
-+
- set(PKG_CONFIG_ARGN)
- 
--if(WIN32)
-+if(QGC_GSTREAMER_PROBE_FOUND)
+-    set(_gst_linux_lib "")
+-    foreach(_triplet IN LISTS _gst_linux_triplet_candidates)
+-        if(EXISTS "${GStreamer_ROOT_DIR}/lib/${_triplet}/gstreamer-1.0")
+-            set(_gst_linux_lib "${GStreamer_ROOT_DIR}/lib/${_triplet}")
+-            break()
+-        endif()
+-    endforeach()
+-    if(NOT _gst_linux_lib)
+-        if(EXISTS "${GStreamer_ROOT_DIR}/lib64/gstreamer-1.0")
+-            set(_gst_linux_lib "${GStreamer_ROOT_DIR}/lib64")
+-        elseif(EXISTS "${GStreamer_ROOT_DIR}/lib/gstreamer-1.0")
+-            set(_gst_linux_lib "${GStreamer_ROOT_DIR}/lib")
+-        else()
+-            message(FATAL_ERROR "Could not locate GStreamer libraries - check installation or set environment/cmake variables")
+-        endif()
 +    if(NOT DEFINED GStreamer_ROOT_DIR)
-+        set(GStreamer_ROOT_DIR "${QGC_GSTREAMER_PROBE_PREFIX}")
++        set(GStreamer_ROOT_DIR "${_qgc_gst_core_probe_PREFIX}")
+     endif()
+ 
+     gstreamer_create_layout_target(
+-        SDK_ROOT "${GStreamer_ROOT_DIR}"
+-        TYPE     FLAT
+-        LIB_PATH "${_gst_linux_lib}"
++        SDK_ROOT     "${GStreamer_ROOT_DIR}"
++        TYPE         FLAT
++        LIB_PATH     "${_qgc_gst_core_probe_LIBDIR}"
++        INCLUDE_PATH "${_qgc_gst_core_probe_INCLUDEDIR}"
+     )
+ 
+-    # Prepend SDK pkgconfig dir so system glib/gobject .pc files remain discoverable.
+-    gstreamer_apply_pkgconfig_env(
+-        MODE SYSTEM_AUGMENT
+-        LIBDIR "${GSTREAMER_LIB_PATH}/pkgconfig"
+-    )
++    # Prepend the core .pc file's own directory (not necessarily under
++    # GSTREAMER_LIB_PATH - e.g. nixpkgs ships .pc files in a separate "dev"
++    # output from the one holding the real .so's) so it - and any glib/gobject
++    # .pc files installed alongside it - stays discoverable even if a caller's
++    # environment later narrows PKG_CONFIG_PATH.
++    pkg_get_variable(_qgc_gst_core_pcdir gstreamer-1.0 pcfiledir)
++    if(_qgc_gst_core_pcdir)
++        gstreamer_apply_pkgconfig_env(
++            MODE SYSTEM_AUGMENT
++            LIBDIR "${_qgc_gst_core_pcdir}"
++        )
 +    endif()
-+    set(GSTREAMER_LIB_PATH "${QGC_GSTREAMER_PROBE_LIBDIR}")
-+    set(GSTREAMER_PLUGIN_PATH "${GSTREAMER_LIB_PATH}/gstreamer-1.0")
-+    set(GSTREAMER_INCLUDE_PATH "${QGC_GSTREAMER_PROBE_INCLUDEDIR}")
-+elseif(WIN32)
-     if(NOT DEFINED GStreamer_ROOT_DIR)
-         if(DEFINED ENV{GSTREAMER_1_0_ROOT_X86_64} AND EXISTS "$ENV{GSTREAMER_1_0_ROOT_X86_64}")
-             set(GStreamer_ROOT_DIR "$ENV{GSTREAMER_1_0_ROOT_X86_64}")
++    unset(_qgc_gst_core_pcdir)
+ endmacro()
+ 
+ # Zero-copy DMABuf GPU path probe. Sets QGC_GST_HAS_DMABUF; consumed by
