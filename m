From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] dcgm: remove static library cruft
Date: Wed, 20 Nov 2024 20:31:41 +0000
Message-ID: <357655.patch.decc7e8faf78@nixpkgs.nixlore.dev>
In-Reply-To: <357655@nixpkgs.nixlore.dev>
References: <357655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357655/commits/decc7e8faf78b117973238fa57dfc396843397b9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static CUDA seems to be broken anyway, the upstream build system is
awkward and uncooperative, and it’s simpler to just patch it to
use dynamic libraries.
---
 pkgs/by-name/dc/dcgm/dynamic-libs.patch | 40 +++++++++++++++++++++++++
 pkgs/by-name/dc/dcgm/package.nix        | 17 +++++------
 2 files changed, 48 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcgm/dynamic-libs.patch

diff --git a/pkgs/by-name/dc/dcgm/dynamic-libs.patch b/pkgs/by-name/dc/dcgm/dynamic-libs.patch
new file mode 100644
index 000000000000..fcc544c75bed
--- /dev/null
+++ b/pkgs/by-name/dc/dcgm/dynamic-libs.patch
@@ -0,0 +1,40 @@
+diff --git a/cmake/FindJsoncpp.cmake b/cmake/FindJsoncpp.cmake
+index abedf7bb85..d7a52f5c7b 100644
+--- a/cmake/FindJsoncpp.cmake
++++ b/cmake/FindJsoncpp.cmake
+@@ -16,8 +16,8 @@
+ 
+ if (NOT TARGET JsonCpp::JsonCpp)
+     find_package(jsoncpp REQUIRED CONFIG)
+-    set(JSONCPP_STATIC_LIBS jsoncpp_static)
+-    set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp_static,INTERFACE_INCLUDE_DIRECTORIES>)
++    set(JSONCPP_STATIC_LIBS jsoncpp)
++    set(JSONCPP_INCLUDE_PATH $<TARGET_PROPERTY:jsoncpp,INTERFACE_INCLUDE_DIRECTORIES>)
+ endif()
+ # set(Jsoncpp_PATH_PREFIXES /usr/local "${Jsoncpp_ROOT}" "$ENV{HOME}")
+ # foreach(prefix ${Jsoncpp_PATH_PREFIXES})
+diff --git a/cmake/FindLibevent.cmake b/cmake/FindLibevent.cmake
+index 354d6f9b99..38aca9534e 100644
+--- a/cmake/FindLibevent.cmake
++++ b/cmake/FindLibevent.cmake
+@@ -26,16 +26,12 @@
+ endforeach()
+ 
+ find_path(LIBEVENT_INCLUDE_DIR evhttp.h event.h PATHS ${Libevent_INCLUDE_PATHS})
+-find_library(LIBEVENT_STATIC_LIB NAMES libevent.a libevent_core.a libevent_extra.a PATHS ${Libevent_LIB_PATHS})
+-find_library(LIBEVENT_PTHREAD_STATIC_LIB NAMES libevent_pthreads.a PATHS ${Libevent_LIB_PATHS})
++find_library(LIBEVENT_STATIC_LIB NAMES libevent.so libevent_core.so libevent_extra.so PATHS ${Libevent_LIB_PATHS})
++find_library(LIBEVENT_PTHREAD_STATIC_LIB NAMES libevent_pthreads.so PATHS ${Libevent_LIB_PATHS})
+ 
+-if (LIBEVENT_INCLUDE_DIR AND LIBEVENT_STATIC_LIB AND LIBEVENT_PTHREAD_STATIC_LIB)
++if (LIBEVENT_INCLUDE_DIR AND LIBEVENT_STATIC_LIB)
+     set(Libevent_FOUND TRUE)
+-    add_library(libevent_event_static STATIC IMPORTED)
+-    set_target_properties(libevent_event_static PROPERTIES IMPORTED_LOCATION ${LIBEVENT_STATIC_LIB})
+-    add_library(libevent_event_pthread STATIC IMPORTED)
+-    set_target_properties(libevent_event_pthread PROPERTIES IMPORTED_LOCATION ${LIBEVENT_PTHREAD_STATIC_LIB})
+-    set(LIBEVENT_STATIC_LIBS libevent_event_static libevent_event_pthread)
++    set(LIBEVENT_STATIC_LIBS ${LIBEVENT_STATIC_LIB} ${LIBEVENT_PTHREAD_STATIC_LIB})
+ else ()
+     set(Libevent_FOUND FALSE)
+ endif ()
diff --git a/pkgs/by-name/dc/dcgm/package.nix b/pkgs/by-name/dc/dcgm/package.nix
index 556846383dd6..58ac8f2f4599 100644
--- a/pkgs/by-name/dc/dcgm/package.nix
+++ b/pkgs/by-name/dc/dcgm/package.nix
@@ -17,8 +17,6 @@
 , symlinkJoin
 , tclap_1_4
 , yaml-cpp
-
-, static ? gcc11Stdenv.hostPlatform.isStatic
 }:
 let
   # DCGM depends on 2 different versions of CUDA at the same time.
@@ -74,6 +72,10 @@ in gcc11Stdenv.mkDerivation rec {
     hash = "sha256-PysxuN5WT7GB0oOvT5ezYeOau6AMVDDWE5HOAcmqw/Y=";
   };
 
+  patches = [
+    ./dynamic-libs.patch
+  ];
+
   hardeningDisable = [ "all" ];
 
   strictDeps = true;
@@ -97,13 +99,10 @@ in gcc11Stdenv.mkDerivation rec {
     plog.dev
     tclap_1_4
 
-    # Dependencies that can be either static or dynamic.
-    (fmt_9.override { enableShared = !static; }) # DCGM's build uses the static outputs regardless of enableShared
-    (yaml-cpp.override { inherit static; stdenv = gcc11Stdenv; })
-
-    # TODO: Dependencies that DCGM's CMake hard-codes to be static-only.
-    (jsoncpp.override { enableStatic = true; })
-    (libevent.override { sslSupport = false; static = true; })
+    fmt_9
+    (yaml-cpp.override { stdenv = gcc11Stdenv; })
+    jsoncpp
+    libevent
   ];
 
   # Add our paths to the CMake flags so FindCuda.cmake can find them.
