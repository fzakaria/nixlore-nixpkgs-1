From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antlr4_13: add patch to fix libantlrcpp_INCLUDE_INSTALL_DIR
Date: Wed, 19 Mar 2025 05:26:21 +0000
Message-ID: <391183.patch.486f01cdfce8@nixpkgs.nixlore.dev>
In-Reply-To: <391183@nixpkgs.nixlore.dev>
References: <391183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391183/commits/486f01cdfce83f474c4d2ac1fd5647d369e1ad69
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #379757
---
 pkgs/development/tools/parsing/antlr/4.nix          |  3 +++
 .../parsing/antlr/include-dir-issue-379757.patch    | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/antlr/include-dir-issue-379757.patch

diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index 53de05307568..13c2358a2a83 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -119,6 +119,9 @@ in {
       # not available in a sandboxed build.
       "-DANTLR_BUILD_CPP_TESTS=OFF"
     ];
+    extraPatches = [
+      ./include-dir-issue-379757.patch
+    ];
   }).antlr;
 
   antlr4_12 = (mkAntlr {
diff --git a/pkgs/development/tools/parsing/antlr/include-dir-issue-379757.patch b/pkgs/development/tools/parsing/antlr/include-dir-issue-379757.patch
new file mode 100644
index 000000000000..9873a15c26ea
--- /dev/null
+++ b/pkgs/development/tools/parsing/antlr/include-dir-issue-379757.patch
@@ -0,0 +1,13 @@
+diff --git a/runtime/Cpp/runtime/CMakeLists.txt b/runtime/Cpp/runtime/CMakeLists.txt
+index be0d8bf03..09f825642 100644
+--- a/runtime/Cpp/runtime/CMakeLists.txt
++++ b/runtime/Cpp/runtime/CMakeLists.txt
+@@ -7,7 +7,7 @@ if (NOT ANTLR_BUILD_SHARED AND NOT ANTLR_BUILD_STATIC)
+   message(FATAL_ERROR "Options ANTLR_BUILD_SHARED and ANTLR_BUILD_STATIC can't both be OFF")
+ endif()
+ 
+-set(libantlrcpp_INCLUDE_INSTALL_DIR "include/antlr4-runtime")
++set(libantlrcpp_INCLUDE_INSTALL_DIR "${CMAKE_INSTALL_INCLUDEDIR}/antlr4-runtime")
+ 
+ set(libantlrcpp_INCLUDE_DIRS
+   ${PROJECT_SOURCE_DIR}/runtime/src
