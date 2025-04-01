From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/72] fix build on mac
Date: Tue, 01 Apr 2025 12:36:25 +0000
Message-ID: <395161.patch.f4b06435ec5c@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/f4b06435ec5cdb4d2e03c386c9555e5b128a206f
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-extract/CMakeLists.txt       | 1 +
 wfs-file-injector/CMakeLists.txt | 1 +
 wfs-fuse/CMakeLists.txt          | 9 +++++----
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/wfs-extract/CMakeLists.txt b/wfs-extract/CMakeLists.txt
index 14ac0090eea4..4483ed723a1e 100644
--- a/wfs-extract/CMakeLists.txt
+++ b/wfs-extract/CMakeLists.txt
@@ -2,6 +2,7 @@ project(wfs-extract VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_11)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfs-file-injector/CMakeLists.txt b/wfs-file-injector/CMakeLists.txt
index 5606ced8c70e..4671a6d9e8d8 100644
--- a/wfs-file-injector/CMakeLists.txt
+++ b/wfs-file-injector/CMakeLists.txt
@@ -2,6 +2,7 @@ project(wfs-file-injector VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_11)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfs-fuse/CMakeLists.txt b/wfs-fuse/CMakeLists.txt
index 4c2c94112b94..251083ae57fb 100644
--- a/wfs-fuse/CMakeLists.txt
+++ b/wfs-fuse/CMakeLists.txt
@@ -2,10 +2,11 @@ project(wfs-fuse VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(wfs-fuse src/wfs-fuse.cpp)
 
-#target_compile_options(${PROJECT_NAME} PRIVATE
-#  $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
-#  $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
-#)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_11)
+target_compile_options(${PROJECT_NAME} PRIVATE
+  $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
+  $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
+)
 
 get_property(wfs_include_dirs TARGET wfslib PROPERTY INCLUDE_DIRECTORIES)
 
