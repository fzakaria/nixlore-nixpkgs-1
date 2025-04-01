From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/72] update to c++20
Date: Tue, 01 Apr 2025 12:36:30 +0000
Message-ID: <395161.patch.ed7c7616795b@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/ed7c7616795b7af1d6a7d317550acf41f3358297
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-extract/CMakeLists.txt       | 2 +-
 wfs-file-injector/CMakeLists.txt | 2 +-
 wfs-fuse/CMakeLists.txt          | 2 +-
 wfslib                           | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/wfs-extract/CMakeLists.txt b/wfs-extract/CMakeLists.txt
index 4483ed723a1e..2f50432f316b 100644
--- a/wfs-extract/CMakeLists.txt
+++ b/wfs-extract/CMakeLists.txt
@@ -2,7 +2,7 @@ project(wfs-extract VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
-target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_11)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfs-file-injector/CMakeLists.txt b/wfs-file-injector/CMakeLists.txt
index 4671a6d9e8d8..f820e69f862d 100644
--- a/wfs-file-injector/CMakeLists.txt
+++ b/wfs-file-injector/CMakeLists.txt
@@ -2,7 +2,7 @@ project(wfs-file-injector VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(${PROJECT_NAME} src/main.cpp)
 
-target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_11)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfs-fuse/CMakeLists.txt b/wfs-fuse/CMakeLists.txt
index 251083ae57fb..f38c36758723 100644
--- a/wfs-fuse/CMakeLists.txt
+++ b/wfs-fuse/CMakeLists.txt
@@ -2,7 +2,7 @@ project(wfs-fuse VERSION 1.0.0 LANGUAGES CXX)
 
 add_executable(wfs-fuse src/wfs-fuse.cpp)
 
-target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_11)
+target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
   $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror>
diff --git a/wfslib b/wfslib
index 057368c77a23..6ea4555f2f9e 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 057368c77a2357b20cfc6e040eed555733327f77
+Subproject commit 6ea4555f2f9e3a12c60e61eee8f0ec87c98168bd
