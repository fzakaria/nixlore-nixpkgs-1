From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_095/100]_fbthrift:_add_patch_for_glog_=E2=89=A5_0.7.0?=
Date: Fri, 10 Jan 2025 23:23:53 +0000
Message-ID: <372782.patch.9a008831fd93@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/9a008831fd9395c62bd8b5853088f9bd148e516b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbthrift/glog-0.7.patch | 87 +++++++++++++++++++++++++
 pkgs/by-name/fb/fbthrift/package.nix    |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/fb/fbthrift/glog-0.7.patch

diff --git a/pkgs/by-name/fb/fbthrift/glog-0.7.patch b/pkgs/by-name/fb/fbthrift/glog-0.7.patch
new file mode 100644
index 000000000000..23cff743614c
--- /dev/null
+++ b/pkgs/by-name/fb/fbthrift/glog-0.7.patch
@@ -0,0 +1,87 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c6b2b2a810..1813c88e42 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -106,7 +106,7 @@ endif ()
+ # Find required dependencies for thrift/lib
+ if (THRIFT_LIB_ONLY OR build_all)
+   find_package(Gflags REQUIRED)
+-  find_package(Glog REQUIRED)
++  find_package(Glog CONFIG REQUIRED)
+   find_package(folly CONFIG REQUIRED)
+   find_package(fizz CONFIG REQUIRED)
+   find_package(wangle CONFIG REQUIRED)
+@@ -119,7 +119,6 @@ if (THRIFT_LIB_ONLY OR build_all)
+   find_package(Threads)
+   include_directories(
+     ${LIBGFLAGS_INCLUDE_DIR}
+-    ${GLOG_INCLUDE_DIRS}
+     ${OPENSSL_INCLUDE_DIR}
+     ${ZSTD_INCLUDE_DIRS}
+     ${Xxhash_INCLUDE_DIR}
+diff --git a/thrift/example/cpp2/CMakeLists.txt b/thrift/example/cpp2/CMakeLists.txt
+index afa28dad61..318860b3d6 100644
+--- a/thrift/example/cpp2/CMakeLists.txt
++++ b/thrift/example/cpp2/CMakeLists.txt
+@@ -28,7 +28,7 @@ target_link_libraries(
+   thriftcpp2
+   chatroom-cpp2
+   ${LIBGFLAGS_LIBRARY}
+-  ${GLOG_LIBRARIES}
++  glog::glog
+ )
+ install(
+   TARGETS example_server
+diff --git a/thrift/lib/cpp/CMakeLists.txt b/thrift/lib/cpp/CMakeLists.txt
+index 6461588a86..8b6ed1b030 100644
+--- a/thrift/lib/cpp/CMakeLists.txt
++++ b/thrift/lib/cpp/CMakeLists.txt
+@@ -45,7 +45,7 @@ target_link_libraries(
+   PUBLIC
+     Folly::folly
+     ${LIBGFLAGS_LIBRARY}
+-    ${GLOG_LIBRARIES}
++    glog::glog
+ )
+ 
+ add_library(
+@@ -121,7 +121,7 @@ target_link_libraries(
+     Boost::boost
+     Folly::folly
+     wangle::wangle
+-    ${GLOG_LIBRARIES}
++    glog::glog
+     ${OPENSSL_LIBRARIES}
+ )
+ 
+@@ -137,7 +137,7 @@ target_link_libraries(
+     thriftprotocol
+     transport
+     Folly::folly
+-    ${GLOG_LIBRARIES}
++    glog::glog
+ )
+ 
+ set(THRIFT1_HEADER_DIRS
+diff --git a/thrift/lib/cpp2/CMakeLists.txt b/thrift/lib/cpp2/CMakeLists.txt
+index f941688ab0..b3609bbc62 100644
+--- a/thrift/lib/cpp2/CMakeLists.txt
++++ b/thrift/lib/cpp2/CMakeLists.txt
+@@ -75,7 +75,7 @@ target_link_libraries(
+     Folly::folly
+     thriftmetadata
+     thriftprotocol
+-    ${GLOG_LIBRARIES}
++    glog::glog
+     ${LIBGFLAGS_LIBRARY}
+ )
+ 
+@@ -206,7 +206,7 @@ target_link_libraries(
+     thrift
+     Folly::folly
+     wangle::wangle
+-    ${GLOG_LIBRARIES}
++    glog::glog
+     thrift-core
+ )
+ 
diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index 7ef22f87bf73..649564e6f8b5 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove a line that breaks the build due to the CMake classic of
     # incorrect path concatenation.
     ./remove-cmake-install-rpath.patch
+
+    ./glog-0.7.patch
   ];
 
   nativeBuildInputs = [
