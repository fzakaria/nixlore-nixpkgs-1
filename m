From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_092/100]_wangle:_add_patch_for_glog_=E2=89=A5_0.7.0?=
Date: Fri, 10 Jan 2025 23:23:50 +0000
Message-ID: <372782.patch.064d4ee22077@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/064d4ee2207704021b40ab43cb00c40f6353c74c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wangle/glog-0.7.patch | 30 +++++++++++++++++++++++++++
 pkgs/by-name/wa/wangle/package.nix    |  4 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/wa/wangle/glog-0.7.patch

diff --git a/pkgs/by-name/wa/wangle/glog-0.7.patch b/pkgs/by-name/wa/wangle/glog-0.7.patch
new file mode 100644
index 000000000000..c80c13d8f78f
--- /dev/null
+++ b/pkgs/by-name/wa/wangle/glog-0.7.patch
@@ -0,0 +1,30 @@
+diff --git a/wangle/CMakeLists.txt b/wangle/CMakeLists.txt
+index 041e73c2b1..2804ad72cf 100644
+--- a/wangle/CMakeLists.txt
++++ b/wangle/CMakeLists.txt
+@@ -66,7 +66,7 @@
+ find_package(fizz CONFIG REQUIRED)
+ find_package(fmt CONFIG REQUIRED)
+ find_package(OpenSSL REQUIRED)
+-find_package(Glog REQUIRED)
++find_package(Glog CONFIG REQUIRED)
+ find_package(gflags CONFIG QUIET)
+ if (gflags_FOUND)
+   message(STATUS "Found gflags from package config")
+@@ -162,7 +162,6 @@
+     ${FOLLY_INCLUDE_DIR}
+     ${Boost_INCLUDE_DIRS}
+     ${OPENSSL_INCLUDE_DIR}
+-    ${GLOG_INCLUDE_DIRS}
+     ${GFLAGS_INCLUDE_DIRS}
+     ${LIBEVENT_INCLUDE_DIR}
+     ${DOUBLE_CONVERSION_INCLUDE_DIR}
+@@ -172,7 +171,7 @@
+   ${FIZZ_LIBRARIES}
+   ${Boost_LIBRARIES}
+   ${OPENSSL_LIBRARIES}
+-  ${GLOG_LIBRARIES}
++  glog::glog
+   ${GFLAGS_LIBRARIES}
+   ${LIBEVENT_LIB}
+   ${DOUBLE_CONVERSION_LIBRARY}
diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index 4efe42070e21..5d1a723a1b82 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-H10BwlKypOuxqrV8BpeJd7gWUqYrCaoW0HwV4I7nxu0=";
   };
 
+  patches = [
+    ./glog-0.7.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
