From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] crow: 1.2.1.2 -> 1.3.0.0
Date: Fri, 06 Jun 2025 09:54:17 +0000
Message-ID: <414478.patch.7f7853ff7af6@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/7f7853ff7af63c2c637003b0a4e7c0b84e1e0cbe
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crow/cpm.patch   | 20 +++++++++++++++++---
 pkgs/by-name/cr/crow/package.nix |  6 ++++--
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/crow/cpm.patch b/pkgs/by-name/cr/crow/cpm.patch
index 20122fb3cc34..d5a6b5b8ce6f 100644
--- a/pkgs/by-name/cr/crow/cpm.patch
+++ b/pkgs/by-name/cr/crow/cpm.patch
@@ -1,6 +1,20 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7dbc2c3..cfdd98d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -11,7 +11,6 @@ project(Crow
+ 
+ set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
+ 
+-include(${CMAKE_CURRENT_SOURCE_DIR}/cmake/CPM.cmake)
+ 
+ # Make sure Findasio.cmake module is found
+ list(APPEND CMAKE_MODULE_PATH ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 67c458c..2873530 100644
 --- a/tests/CMakeLists.txt
 +++ b/tests/CMakeLists.txt
-@@ -5,18 +5,9 @@
+@@ -5,18 +5,9 @@ set(CMAKE_POLICY_DEFAULT_CMP0077 new)
  set(CMAKE_POLICY_WARNING_CMP0126 new)
  
  include(${CMAKE_SOURCE_DIR}/cmake/compiler_options.cmake)
@@ -9,7 +23,7 @@
 +find_package(Catch2 REQUIRED)
  
 -CPMAddPackage(Catch2
--  VERSION 3.7.0
+-  VERSION 3.10.0
 -  GITHUB_REPOSITORY catchorg/Catch2
 -  OPTIONS
 -  "CATCH_INSTALL_DOCS Off"
@@ -19,4 +33,4 @@
 -  
  enable_testing()
  
- set(TEST_SRCS
+ # list the test sources
diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
index ec2898d65c10..65ed605821db 100644
--- a/pkgs/by-name/cr/crow/package.nix
+++ b/pkgs/by-name/cr/crow/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crow";
-  version = "1.2.1.2";
+  version = "1.3.0.0";
 
   src = fetchFromGitHub {
     owner = "CrowCpp";
     repo = "Crow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iQ2owNry4LOmMxyO5L7O7XZB5vwUf+ZuZL76hZ6FThk=";
+    hash = "sha256-QLYQ0RouqDDvhnBF79O/9M7IwlF0eQ3HTqR6bXWm574=";
   };
 
   patches = [
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "CROW_BUILD_EXAMPLES" false)
+    # Requires more non-trivial patches to get around CPM
+    (lib.cmakeBool "CROW_GENERATE_SBOM" false)
   ];
 
   doCheck = true;
