From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_16/16]_watchman:_add_patch_for_glog_=E2=89=A5_0.7.0?=
Date: Mon, 06 Jan 2025 23:59:10 +0000
Message-ID: <371610.patch.e9e5260a6e4e@nixpkgs.nixlore.dev>
In-Reply-To: <371610@nixpkgs.nixlore.dev>
References: <371610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371610/commits/e9e5260a6e4eff03f68f6d9045f52adc2c60360b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchman/glog-0.7.patch | 21 +++++++++++++++++++++
 pkgs/by-name/wa/watchman/package.nix    |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/wa/watchman/glog-0.7.patch

diff --git a/pkgs/by-name/wa/watchman/glog-0.7.patch b/pkgs/by-name/wa/watchman/glog-0.7.patch
new file mode 100644
index 000000000000..30eaa67b424e
--- /dev/null
+++ b/pkgs/by-name/wa/watchman/glog-0.7.patch
@@ -0,0 +1,21 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index dd6eec3320..ee74ab0008 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -333,7 +333,7 @@
+ find_package(Gflags REQUIRED)
+ include_directories(SYSTEM ${GFLAGS_INCLUDE_DIR})
+ 
+-find_package(Glog REQUIRED)
++find_package(Glog CONFIG REQUIRED)
+ add_compile_definitions(GLOG_NO_ABBREVIATED_SEVERITIES)
+ 
+ # We indirectly depend on boost.  This logic needs to match
+@@ -479,7 +479,6 @@
+ )
+ target_include_directories(third_party_deps INTERFACE
+   ${FOLLY_INCLUDE_DIR}
+-  ${GLOG_INCLUDE_DIR}
+   ${GFLAGS_INCLUDE_DIR}
+   ${Boost_INCLUDE_DIRS}
+ )
diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index 6f8eb1050632..50d155809a40 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-W37+xs+Fj2yL9KzR9CugfgbFl+g3f+2Dx+xL9MpQEQ4=";
   };
 
+  patches = [
+    ./glog-0.7.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja
