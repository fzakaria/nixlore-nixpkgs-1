From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/74] qgroundcontrol: fix GStreamer discovery for nixpkgs' split-output packaging
Date: Fri, 30 May 2025 06:59:40 +0000
Message-ID: <412266.patch.e8846bbb8b62@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/e8846bbb8b624770353335cf884ff4f9ee7546e4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QGC's FindGStreamer.cmake assumes a single FHS-style root for all of
GStreamer's libraries/plugins/headers; nixpkgs instead gives every
gst_all_1 component its own store path, so point it at those directly
instead of inventing CMake-side substitutions for variables the real
GStreamer project already exposes through its own pkg-config files.

Also stop vendoring+recompiling QGC's own copy of gst-plugins-good's
qml6gl plugin sources: gst-plugins-good (built with qt6Support here)
already produces that plugin as a normal, dynamically-loaded GStreamer
plugin, so rely on that instead of a second static copy.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../no-static-qml6-plugin.patch               |  23 +++
 pkgs/by-name/qg/qgroundcontrol/package.nix    |  18 ++
 .../use-nixpkgs-gst-qt6-sources.patch         | 174 ++++++++++++++++++
 .../use-nixpkgs-gstreamer-root.patch          |  34 ++++
 4 files changed, 249 insertions(+)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch b/pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch
new file mode 100644
index 000000000000..5843a9202043
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/no-static-qml6-plugin.patch
@@ -0,0 +1,23 @@
+diff --git a/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc b/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc
+index 1111111..2222222 100644
+--- a/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc
++++ b/src/VideoManager/VideoReceiver/GStreamer/GStreamer.cc
+@@ -42,7 +42,6 @@
+ GST_PLUGIN_STATIC_DECLARE(opengl);
+ GST_PLUGIN_STATIC_DECLARE(openh264);
+ GST_PLUGIN_STATIC_DECLARE(playback);
+-GST_PLUGIN_STATIC_DECLARE(qml6);
+ GST_PLUGIN_STATIC_DECLARE(qsv);
+ GST_PLUGIN_STATIC_DECLARE(rtp);
+ GST_PLUGIN_STATIC_DECLARE(rtpmanager);
+@@ -120,10 +119,6 @@
+     #endif
+ #endif
+ 
+-// #if !defined(GST_PLUGIN_qml6_FOUND) && defined(QGC_GST_STATIC_BUILD)
+-    GST_PLUGIN_STATIC_REGISTER(qml6);
+-// #endif
+-
+     GST_PLUGIN_STATIC_REGISTER(qgc);
+ }
+ 
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 952835b1c4b1..ddc290cca726 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -49,8 +49,26 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-nixpkgs-compression.patch
     ./use-nixpkgs-geographiclib.patch
     ./use-nixpkgs-shapelib.patch
+    # QGC's own FindGStreamer.cmake assumes a single FHS-style root
+    # (/usr/lib/gstreamer-1.0, /usr/include); nixpkgs splits each component
+    # into its own store path, so point it at the real ones directly.
+    ./use-nixpkgs-gstreamer-root.patch
+    # gstqml6gl vendors a copy of the ext/qt6 sources that gst-plugins-good's
+    # own meson build already compiles into libgstqml6.so when built with
+    # Qt6 support (which our gst-plugins-good buildInput is); rely on that
+    # real, dynamically-loaded plugin instead of recompiling a second copy.
+    # See prePatch below, which removes the vendored copy outright.
+    ./use-nixpkgs-gst-qt6-sources.patch
+    ./no-static-qml6-plugin.patch
   ];
 
+  # Never let a vendored copy of a dependency's sources (checked into QGC's
+  # own repo as a fallback) get built instead of the real nixpkgs package: it
+  # would silently stop tracking overlays/updates to that package.
+  prePatch = ''
+    rm -rf src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/qt6
+  '';
+
   # Unvendor CPM. cpm-cmake's setup hook sets CPM_LOCAL_PACKAGES_ONLY, which
   # makes every remaining (unpatched) CPMAddPackage call resolve via
   # find_package against the real nixpkgs packages below instead of
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch
new file mode 100644
index 000000000000..da2e6e4b3033
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gst-qt6-sources.patch
@@ -0,0 +1,174 @@
+diff --git a/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt b/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt
++++ b/src/VideoManager/VideoReceiver/GStreamer/gstqml6gl/CMakeLists.txt
+@@ -1,159 +1,10 @@
+-qt_add_library(gstqml6gl STATIC)
+-
+-if(MACOS)
+-    # Using FindGStreamer.cmake is currently bypassed on MACOS since it doesn't work
+-    # So for now we hack in a simple hardwired setup which does work
+-    find_library(GSTREAMER_FRAMEWORK GStreamer)
+-    set(GST_PLUGINS_VERSION 1.24.12)
+-    set(GSTREAMER_FRAMEWORK_PATH "/Library/Frameworks/GStreamer.framework")
+-    if(NOT EXISTS "${GSTREAMER_FRAMEWORK_PATH}")
+-        message(FATAL_ERROR "GStreamer.framework not found at ${GSTREAMER_FRAMEWORK_PATH}. Install GStreamer using tools/setup/install-dependencies-osx.sh script")
+-    endif()
+-    target_link_libraries(gstqml6gl PUBLIC "$<LINK_LIBRARY:FRAMEWORK,${GSTREAMER_FRAMEWORK_PATH}>")
+-    target_include_directories(gstqml6gl PUBLIC "${GSTREAMER_FRAMEWORK_PATH}/Headers")
+-else()
+-    target_link_libraries(gstqml6gl PUBLIC GStreamer::GStreamer)
+-endif()
+-
+-# if(GST_PLUGIN_qml6_FOUND)
+-#     # Don't Download & Build if gstreamer1.0-qt6 gstqml6 was found
+-#     return()
+-# endif()
+-
+-################################################################################
+-
+-if(GStreamer_VERSION VERSION_GREATER_EQUAL 1.22)
+-    # Use Latest Revisions for each minor version: 1.20.7, 1.22.12, 1.24.12, 1.26.1
+-    string(REPLACE "." ";" GST_VERSION_LIST ${GStreamer_VERSION})
+-    list(GET GST_VERSION_LIST 0 GST_VERSION_MAJOR)
+-    list(GET GST_VERSION_LIST 1 GST_VERSION_MINOR)
+-    list(GET GST_VERSION_LIST 2 GST_VERSION_PATCH)
+-
+-    if(GST_VERSION_MINOR EQUAL 20)
+-        set(GST_VERSION_PATCH 7)
+-    elseif(GST_VERSION_MINOR EQUAL 22)
+-        set(GST_VERSION_PATCH 12)
+-    elseif(GST_VERSION_MINOR EQUAL 24)
+-        set(GST_VERSION_PATCH 12)
+-    elseif(GST_VERSION_MINOR EQUAL 26)
+-        set(GST_VERSION_PATCH 1)
+-    endif()
+-
+-    set(GST_PLUGINS_VERSION ${GST_VERSION_MAJOR}.${GST_VERSION_MINOR}.${GST_VERSION_PATCH})
+-
+-    # URL_HASH https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${GST_PLUGINS_VERSION}.tar.xz.sha256sum
+-    CPMAddPackage(
+-        NAME gstreamer_good_plugins
+-        VERSION ${GST_PLUGINS_VERSION}
+-        # URL https://gitlab.freedesktop.org/gstreamer/gstreamer/-/archive/${GST_PLUGINS_VERSION}/gstreamer-${GST_PLUGINS_VERSION}.zip?path=subprojects/gst-plugins-good/ext/qt6
+-        URL https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${GST_PLUGINS_VERSION}.tar.xz
+-    )
+-    set(QGC_GST_QT6_PLUGIN_PATH "${gstreamer_good_plugins_SOURCE_DIR}/ext/qt6")
+-else()
+-    set(QGC_GST_QT6_PLUGIN_PATH "${CMAKE_CURRENT_SOURCE_DIR}/qt6")
+-endif()
+-
+-################################################################################
+-
+-file(READ ${QGC_GST_QT6_PLUGIN_PATH}/qt6glitem.h FILE_CONTENTS)
+-string(FIND "${FILE_CONTENTS}" "#include <QtQuick/QQuickWindow>" GST_FIX_INCLUDES)
+-if(GST_FIX_INCLUDES EQUAL -1)
+-    string(REPLACE "#include <QtGui/QOpenGLFunctions>" "#include <QtGui/QOpenGLFunctions>\n#include <QtQuick/QQuickWindow>" FILE_CONTENTS "${FILE_CONTENTS}")
+-    file(WRITE ${QGC_GST_QT6_PLUGIN_PATH}/qt6glitem.h "${FILE_CONTENTS}")
+-endif()
+-
+-################################################################################
+-
+-file(GLOB gstqml6gl_SRCS
+-    ${QGC_GST_QT6_PLUGIN_PATH}/*.cc
+-    ${QGC_GST_QT6_PLUGIN_PATH}/*.h
+-)
+-target_sources(gstqml6gl PRIVATE ${gstqml6gl_SRCS})
+-
+-target_link_libraries(gstqml6gl
+-    PRIVATE
+-        Qt6::Core
+-        Qt6::Gui
+-        Qt6::GuiPrivate
+-        Qt6::Qml
+-        Qt6::Quick
+-)
+-
+-target_include_directories(gstqml6gl PUBLIC ${QGC_GST_QT6_PLUGIN_PATH})
+-
+-################################################################################
+-
+-if(EXISTS "${QGC_GST_QT6_PLUGIN_PATH}/resources.qrc")
+-    find_package(Qt6 REQUIRED COMPONENTS ShaderTools)
+-
+-    set(SHADERS
+-        "${QGC_GST_QT6_PLUGIN_PATH}/vertex.vert"
+-        "${QGC_GST_QT6_PLUGIN_PATH}/YUV_TRIPLANAR.frag"
+-        "${QGC_GST_QT6_PLUGIN_PATH}/RGBA.frag"
+-    )
+-
+-    set(OUTPUTS
+-        vertex.vert.qsb
+-        YUV_TRIPLANAR.frag.qsb
+-        RGBA.frag.qsb
+-    )
+-
+-    if(EXISTS "${QGC_GST_QT6_PLUGIN_PATH}/YUV_BIPLANAR.frag")
+-        LIST(APPEND SHADERS "${QGC_GST_QT6_PLUGIN_PATH}/YUV_BIPLANAR.frag")
+-        LIST(APPEND OUTPUTS "YUV_BIPLANAR.frag.qsb")
+-    endif()
+-
+-    qt6_add_shaders(gstqml6gl "gstqml6gl_shaders"
+-        PREFIX "/org/freedesktop/gstreamer/qml6"
+-        GLSL "100 es,120,330"
+-        OUTPUT_TARGETS gstqml6gl_shaders
+-        FILES ${SHADERS}
+-        OUTPUTS ${OUTPUTS}
+-        BATCHABLE
+-    )
+-
+-    # if(EXISTS "${QGC_GST_QT6_PLUGIN_PATH}/RGBA_gles.frag")
+-    #     set(RGBA_SHADER_EXTERNAL "${CMAKE_CURRENT_BINARY_DIR}/.qsb/_RGBA.frag.qsb")
+-    #     file(COPY_FILE "${CMAKE_CURRENT_BINARY_DIR}/.qsb/RGBA.frag.qsb" "${RGBA_SHADER_EXTERNAL}")
+-    #     qt6_add_shaders(gstqml6gl "gstqml6gl_shaders1"
+-    #         PREFIX "/org/freedesktop/gstreamer/qml6"
+-    #         OUTPUT_TARGETS gstqml6gl_shaders1
+-    #         FILES "${RGBA_SHADER_EXTERNAL}@glsl,100es,${QGC_GST_QT6_PLUGIN_PATH}/RGBA_gles.frag"
+-    #         OUTPUTS "RGBA.frag.qsb.external"
+-    #     )
+-    # endif()
+-endif()
+-
+-################################################################################
+-
+-if(GStreamer_GlX11_FOUND)
+-    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_X11)
+-endif()
+-
+-if(GStreamer_GlEgl_FOUND)
+-    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_EGLFS)
+-endif()
+-
+-if(GStreamer_GlWayland_FOUND)
+-    find_package(Qt6 COMPONENTS WaylandClient)
+-    if(TARGET Qt6::WaylandClient)
+-        target_link_libraries(gstqml6gl PUBLIC Qt6::WaylandClient)
+-    endif()
+-    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_WAYLAND)
+-endif()
+-
+-if(ANDROID)
+-    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_ANDROID)
+-elseif(WIN32)
+-    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_WIN32)
+-elseif(MACOS)
+-    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_MAC)
+-elseif(IOS)
+-    target_compile_definitions(gstqml6gl PRIVATE HAVE_QT_IOS)
+-endif()
+-
+-target_compile_definitions(gstqml6gl
+-    PRIVATE
+-        HAVE_QT_QPA_HEADER
+-        QT_QPA_HEADER=<QtGui/qpa/qplatformnativeinterface.h>
+-)
++# Upstream vendors ext/qt6 from a gst-plugins-good release (or a local copy
++# of the same sources, removed by our prePatch) and statically links+
++# registers it as the qml6 GStreamer plugin. We build gst-plugins-good with
++# Qt6 support instead, which already produces and installs the real
++# libgstqml6.so; GStreamer's own plugin scanner finds it dynamically via
++# GST_PLUGIN_SYSTEM_PATH (wired up for every gst_all_1 buildInput) at
++# runtime, so nothing needs to be compiled here - this target only needs to
++# exist for `if(TARGET gstqml6gl)` in the parent CMakeLists.txt.
++qt_add_library(gstqml6gl INTERFACE)
++target_link_libraries(gstqml6gl INTERFACE GStreamer::GStreamer)
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch
new file mode 100644
index 000000000000..a257238dc4d9
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-gstreamer-root.patch
@@ -0,0 +1,34 @@
+diff --git a/cmake/find-modules/FindGStreamer.cmake b/cmake/find-modules/FindGStreamer.cmake
+index 1111111..2222222 100644
+--- a/cmake/find-modules/FindGStreamer.cmake
++++ b/cmake/find-modules/FindGStreamer.cmake
+@@ -36,9 +36,28 @@
+ 
+ ################################################################################
+ 
++# Prefer plain pkg-config discovery - what GStreamer itself ships .pc files
++# for - over guessing a platform-specific installation root. This is how any
++# system with GStreamer's pkg-config files already on PKG_CONFIG_PATH (as
++# nixpkgs, and most Linux package managers, ensure for their dependencies)
++# actually finds it; the per-platform root-dir guessing below only runs as a
++# fallback for setups where that isn't the case (e.g. Windows, or the
++# prebuilt SDKs fetched for Android/iOS).
++find_package(PkgConfig QUIET)
++if(PKG_CONFIG_FOUND)
++    pkg_check_modules(QGC_GSTREAMER_PROBE QUIET gstreamer-1.0>=${GStreamer_FIND_VERSION})
++endif()
++
+ set(PKG_CONFIG_ARGN)
+ 
+-if(WIN32)
++if(QGC_GSTREAMER_PROBE_FOUND)
++    if(NOT DEFINED GStreamer_ROOT_DIR)
++        set(GStreamer_ROOT_DIR "${QGC_GSTREAMER_PROBE_PREFIX}")
++    endif()
++    set(GSTREAMER_LIB_PATH "${QGC_GSTREAMER_PROBE_LIBDIR}")
++    set(GSTREAMER_PLUGIN_PATH "${GSTREAMER_LIB_PATH}/gstreamer-1.0")
++    set(GSTREAMER_INCLUDE_PATH "${QGC_GSTREAMER_PROBE_INCLUDEDIR}")
++elseif(WIN32)
+     if(NOT DEFINED GStreamer_ROOT_DIR)
+         if(DEFINED ENV{GSTREAMER_1_0_ROOT_X86_64} AND EXISTS "$ENV{GSTREAMER_1_0_ROOT_X86_64}")
+             set(GStreamer_ROOT_DIR "$ENV{GSTREAMER_1_0_ROOT_X86_64}")
