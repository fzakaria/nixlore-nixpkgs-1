From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/72] Update wfslib, requirements. Fix wfs-fuse CMakeFile. Fix prints in wfs-extract
Date: Tue, 01 Apr 2025 12:36:45 +0000
Message-ID: <395161.patch.93095b21a8db@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/93095b21a8db46b6d5305bc83124b64036c6ab5e
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                | 2 +-
 vcpkg.json               | 1 +
 wfs-extract/src/main.cpp | 6 +++---
 wfs-fuse/CMakeLists.txt  | 8 ++++++--
 wfslib                   | 2 +-
 5 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/README.md b/README.md
index 89890fd10dae..cca625ea1340 100644
--- a/README.md
+++ b/README.md
@@ -93,7 +93,7 @@ sudo wfs-fuse /dev/sdb /mnt --otp otp.bin --seeprom seeprom.bin -o default_permi
 
 ## Build
 Requirements:
-* Visual Studio 2022 / GCC 11+ / LLVM 14+
+* Visual Studio 2022 17.4+ / GCC 11+ / LLVM 16+
 * CMake 3.20+
 * Ninja
 
diff --git a/vcpkg.json b/vcpkg.json
index dfcab8efd1b5..729886cb63ed 100644
--- a/vcpkg.json
+++ b/vcpkg.json
@@ -3,6 +3,7 @@
   "version-string": "1.0.0",
   "dependencies": [
     "boost-algorithm",
+    "boost-dynamic-bitset",
     "boost-endian",
     "boost-format",
     "boost-iostreams",
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 2557b4bd23e4..b07dd34de658 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -30,7 +30,7 @@ void dumpdir(const std::filesystem::path& target,
     target_dir /= path;
   if (!std::filesystem::exists(target_dir)) {
     if (!std::filesystem::create_directories(target_dir)) {
-      std::cerr << "Error: Failed to create directory " << (target_dir) << std::endl;
+      std::cerr << "Error: Failed to create directory " << target_dir.string() << std::endl;
       return;
     }
   }
@@ -51,7 +51,7 @@ void dumpdir(const std::filesystem::path& target,
           stream.read(data.data(), std::min(data.size(), to_read));
           auto read = stream.gcount();
           if (read <= 0) {
-            std::cerr << "Error: Failed to read /" << npath << std::endl;
+            std::cerr << "Error: Failed to read /" << npath.generic_string() << std::endl;
             break;
           }
           output_file.write(data.data(), read);
@@ -61,7 +61,7 @@ void dumpdir(const std::filesystem::path& target,
       }
     }
   } catch (std::exception&) {
-    std::cerr << "Error: Failed to dump folder /" << path << std::endl;
+    std::cerr << "Error: Failed to dump folder /" << path.generic_string() << std::endl;
   }
 }
 
diff --git a/wfs-fuse/CMakeLists.txt b/wfs-fuse/CMakeLists.txt
index ebc1de10b37b..24613833a8d0 100644
--- a/wfs-fuse/CMakeLists.txt
+++ b/wfs-fuse/CMakeLists.txt
@@ -11,7 +11,7 @@ add_executable(${PROJECT_NAME} src/main.cpp)
 target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_20)
 target_compile_options(${PROJECT_NAME} PRIVATE
   $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>
-  $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror  -D_FILE_OFFSET_BITS=64>
+  $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic -Werror -D_FILE_OFFSET_BITS=64>
 )
 
 if(BUILD_STATIC AND MSVC)
@@ -21,7 +21,11 @@ endif()
 
 get_property(wfs_include_dirs TARGET wfslib PROPERTY INCLUDE_DIRECTORIES)
 
-target_include_directories(${PROJECT_NAME} PRIVATE ${wfs_include_dirs})
+target_include_directories(${PROJECT_NAME}
+    PRIVATE
+        ${wfs_include_dirs}
+        ${FUSE_INCLUDE_DIR}
+)
 
 target_link_libraries(${PROJECT_NAME}
     PRIVATE
diff --git a/wfslib b/wfslib
index c6ae08a7bbe9..41f7b257eab0 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit c6ae08a7bbe991cb4f46a2287387be309d1100a6
+Subproject commit 41f7b257eab0f6c408275fe407239baed63844ad
