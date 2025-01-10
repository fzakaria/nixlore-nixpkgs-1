From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_097/100]_fb303:_add_patch_for_glog_=E2=89=A5_0.7.0?=
Date: Fri, 10 Jan 2025 23:23:55 +0000
Message-ID: <372782.patch.6070282af388@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/6070282af3886cb0a382e1d758b25b4f41540c6b
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fb303/glog-0.7.patch | 29 ++++++++++++++++++++++++++++
 pkgs/by-name/fb/fb303/package.nix    |  4 ++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/fb/fb303/glog-0.7.patch

diff --git a/pkgs/by-name/fb/fb303/glog-0.7.patch b/pkgs/by-name/fb/fb303/glog-0.7.patch
new file mode 100644
index 000000000000..ef95f550f121
--- /dev/null
+++ b/pkgs/by-name/fb/fb303/glog-0.7.patch
@@ -0,0 +1,29 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 477b8d6a55..cfeae9ab3f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -56,7 +56,7 @@
+ 
+ find_package(Gflags REQUIRED)
+ 
+-find_package(Glog MODULE REQUIRED)
++find_package(Glog CONFIG REQUIRED)
+ 
+ find_package(folly CONFIG REQUIRED)
+ 
+@@ -88,7 +88,6 @@
+ 
+ target_include_directories(fb303 PUBLIC
+   ${GFLAGS_INCLUDE_DIR}
+-  ${GLOG_INCLUDE_DIR}
+   ${DOUBLE_CONVERSION_INCLUDE_DIR}
+   $<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}>
+   $<INSTALL_INTERFACE:${INCLUDE_INSTALL_DIR}>
+@@ -98,6 +97,7 @@
+   fb303_thrift_cpp
+   Folly::folly
+   FBThrift::thrift
++  glog::glog
+ )
+ 
+ install(
diff --git a/pkgs/by-name/fb/fb303/package.nix b/pkgs/by-name/fb/fb303/package.nix
index 26bfa007e637..c8f621acd987 100644
--- a/pkgs/by-name/fb/fb303/package.nix
+++ b/pkgs/by-name/fb/fb303/package.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SW1dRo1Wr14eHzYPg7Wm4QypFpNGXeaFlreEVWWyWgs=";
   };
 
+  patches = [
+    ./glog-0.7.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
