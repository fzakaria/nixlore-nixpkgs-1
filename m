From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] taskflow: 3.7.0 -> 3.8.0
Date: Tue, 15 Oct 2024 05:01:33 +0000
Message-ID: <348681.patch.bf3c22db390d@nixpkgs.nixlore.dev>
In-Reply-To: <348681@nixpkgs.nixlore.dev>
References: <348681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348681/commits/bf3c22db390d65825600556752c825086d2519dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/taskflow/taskflow/compare/v3.7.0...v3.8.0

Changelog: https://taskflow.github.io/taskflow/release-3-8-0.html
---
 pkgs/development/libraries/taskflow/default.nix           | 4 ++--
 .../development/libraries/taskflow/unvendor-doctest.patch | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/taskflow/default.nix b/pkgs/development/libraries/taskflow/default.nix
index cdb5303f1a11..f76fd5dae410 100644
--- a/pkgs/development/libraries/taskflow/default.nix
+++ b/pkgs/development/libraries/taskflow/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "taskflow";
-  version = "3.7.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "taskflow";
     repo = "taskflow";
     rev = "v${version}";
-    hash = "sha256-q2IYhG84hPIZhuogWf6ojDG9S9ZyuJz9s14kQyIc6t0=";
+    hash = "sha256-gim1QQKtzMXz8BmNg5YeN4mcveiid5MrS8IrTaTtZ1Y=";
   };
 
   patches = [
diff --git a/pkgs/development/libraries/taskflow/unvendor-doctest.patch b/pkgs/development/libraries/taskflow/unvendor-doctest.patch
index 85f2e1fcff98..2caea7fe4613 100644
--- a/pkgs/development/libraries/taskflow/unvendor-doctest.patch
+++ b/pkgs/development/libraries/taskflow/unvendor-doctest.patch
@@ -1,5 +1,5 @@
 diff --git a/unittests/CMakeLists.txt b/unittests/CMakeLists.txt
-index 3397d798..8277191e 100644
+index c1fef333..eaf387ea 100644
 --- a/unittests/CMakeLists.txt
 +++ b/unittests/CMakeLists.txt
 @@ -1,6 +1,6 @@
@@ -9,11 +9,11 @@ index 3397d798..8277191e 100644
 +include(@doctest@/lib/cmake/doctest/doctest.cmake)
  
  list(APPEND TF_UNITTESTS 
-   utility 
-@@ -24,7 +24,7 @@ list(APPEND TF_UNITTESTS
+   test_utility 
+@@ -44,7 +44,7 @@ endif()
  foreach(unittest IN LISTS TF_UNITTESTS)
    add_executable(${unittest} ${unittest}.cpp)
-   target_link_libraries(${unittest} ${PROJECT_NAME} tf::default_settings)
+   target_link_libraries(${unittest} ${PROJECT_NAME} ${ATOMIC_LIBRARY} tf::default_settings)
 -  target_include_directories(${unittest} PRIVATE ${TF_3RD_PARTY_DIR}/doctest)
 +  target_include_directories(${unittest} PRIVATE @doctest@/include/doctest)
    doctest_discover_tests(${unittest})
