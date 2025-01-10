From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_088/100]_fizz:_add_patch_for_glog_=E2=89=A5_0.7.0?=
Date: Fri, 10 Jan 2025 23:23:46 +0000
Message-ID: <372782.patch.b47bfcac9407@nixpkgs.nixlore.dev>
In-Reply-To: <372782@nixpkgs.nixlore.dev>
References: <372782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372782/commits/b47bfcac940720362115d2fb885447ff55dd10db
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fizz/glog-0.7.patch | 30 +++++++++++++++++++++++++++++
 pkgs/by-name/fi/fizz/package.nix    |  4 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/fi/fizz/glog-0.7.patch

diff --git a/pkgs/by-name/fi/fizz/glog-0.7.patch b/pkgs/by-name/fi/fizz/glog-0.7.patch
new file mode 100644
index 000000000000..263cce53baa9
--- /dev/null
+++ b/pkgs/by-name/fi/fizz/glog-0.7.patch
@@ -0,0 +1,30 @@
+diff --git a/fizz/CMakeLists.txt b/fizz/CMakeLists.txt
+index c60177c2b9..425326c529 100644
+--- a/fizz/CMakeLists.txt
++++ b/fizz/CMakeLists.txt
+@@ -50,7 +50,7 @@
+ find_package(fmt CONFIG REQUIRED)
+ 
+ find_package(OpenSSL REQUIRED)
+-find_package(Glog REQUIRED)
++find_package(Glog CONFIG REQUIRED)
+ find_package(Threads REQUIRED)
+ find_package(Zstd REQUIRED)
+ if (UNIX AND NOT APPLE)
+@@ -198,7 +198,6 @@
+     ${sodium_INCLUDE_DIR}
+     ${ZSTD_INCLUDE_DIR}
+   PRIVATE
+-    ${GLOG_INCLUDE_DIRS}
+     ${FIZZ_INCLUDE_DIRECTORIES}
+ )
+ 
+@@ -212,7 +211,7 @@
+     ZLIB::ZLIB
+     ${ZSTD_LIBRARY}
+   PRIVATE
+-    ${GLOG_LIBRARIES}
++    glog::glog
+     ${GFLAGS_LIBRARIES}
+     ${FIZZ_LINK_LIBRARIES}
+     ${CMAKE_DL_LIBS}
diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 7079baf88e2a..3d09d856ef4f 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ENMWP4CkJHe6Z0qsRNkmgw8NcYQvduAs7jIZLwirsCs=";
   };
 
+  patches = [
+    ./glog-0.7.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
