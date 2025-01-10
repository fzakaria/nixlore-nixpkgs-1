From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_099/100]_edencommon:_add_patch_for_glog_=E2=89=A5_0.7.0?=
Date: Fri, 10 Jan 2025 23:23:57 +0000
Message-ID: <372782.patch.05f5a382f788@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/05f5a382f7888529d3190c6d81060db2ca24da22
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edencommon/glog-0.7.patch | 27 +++++++++++++++++++++++
 pkgs/by-name/ed/edencommon/package.nix    | 12 ++++++----
 2 files changed, 35 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ed/edencommon/glog-0.7.patch

diff --git a/pkgs/by-name/ed/edencommon/glog-0.7.patch b/pkgs/by-name/ed/edencommon/glog-0.7.patch
new file mode 100644
index 000000000000..1c9431c58c86
--- /dev/null
+++ b/pkgs/by-name/ed/edencommon/glog-0.7.patch
@@ -0,0 +1,27 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 8d7b3454df..2ce7b5af1a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -50,8 +50,7 @@
+   "${CMAKE_CURRENT_SOURCE_DIR}/build/fbcode_builder/CMake"
+   ${CMAKE_MODULE_PATH})
+ 
+-find_package(Glog MODULE REQUIRED)
+-include_directories(${GLOG_INCLUDE_DIR})
++find_package(Glog CONFIG REQUIRED)
+ 
+ find_package(Gflags REQUIRED)
+ include_directories(${GFLAGS_INCLUDE_DIR})
+diff --git a/eden/common/testharness/CMakeLists.txt b/eden/common/testharness/CMakeLists.txt
+index bef7421906..f35067efa9 100644
+--- a/eden/common/testharness/CMakeLists.txt
++++ b/eden/common/testharness/CMakeLists.txt
+@@ -19,7 +19,7 @@
+     ${BOOST_LIBRARIES}
+     Folly::folly_test_util
+     ${LIBGMOCK_LIBRARIES}
+-    ${GLOG_LIBRARY}
++    glog::glog
+ )
+ 
+ target_include_directories(
diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
index 6b857df4fd3c..b205a2653663 100644
--- a/pkgs/by-name/ed/edencommon/package.nix
+++ b/pkgs/by-name/ed/edencommon/package.nix
@@ -35,10 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9JCyXFWglnIuDw5jSSqcnuMfQ2JXMdNwFVyyBccjoag=";
   };
 
-  patches = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Test discovery timeout is bizarrely flaky on `x86_64-darwin`
-    ./increase-test-discovery-timeout.patch
-  ];
+  patches =
+    [
+      ./glog-0.7.patch
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+      # Test discovery timeout is bizarrely flaky on `x86_64-darwin`
+      ./increase-test-discovery-timeout.patch
+    ];
 
   nativeBuildInputs = [
     cmake
