From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/72] update wfslib (few refactors and gcc-14 update) (#37)
Date: Tue, 01 Apr 2025 12:37:15 +0000
Message-ID: <395161.patch.5a36edc9c1ef@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/5a36edc9c1ef68a75f8bfcdfb1b58551c29d67dd
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml    | 13 ++++++----
 CMakeLists.txt                 |  5 ++++
 CMakePresets.json              | 34 +++++++++++++++++++++++++-
 README.md                      |  2 +-
 vcpkg.json                     |  1 +
 wfs-extract/src/main.cpp       |  8 +++----
 wfs-file-injector/src/main.cpp |  2 +-
 wfs-fuse/src/main.cpp          | 24 +++++++++----------
 wfs-info/src/main.cpp          | 43 ++++++++++++++++-----------------
 wfs-reencryptor/src/main.cpp   | 44 +++++++++++++++++++---------------
 wfslib                         |  2 +-
 11 files changed, 113 insertions(+), 65 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index d932eeffaa22..d5e93377e8b2 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -21,8 +21,8 @@ jobs:
             configure_preset: "static"
             build_preset: "static-release"
             release_name: "linux-x86-64"
-            cc: "gcc-13"
-            cxx: "g++-13"
+            cc: "gcc-14"
+            cxx: "g++-14"
 
           - platform: windows-latest
             configure_preset: "windows-static"
@@ -58,7 +58,12 @@ jobs:
           vcpkgJsonGlob: "vcpkg.json"
 
       - name: Install requirements
-        run: sudo apt install libfuse-dev gcc-13 g++-13
+        run: |
+          # Temporary until gcc-14 is officialy released and available on the runner
+          sudo add-apt-repository "deb http://archive.ubuntu.com/ubuntu/ noble main universe"
+          sudo apt update
+          sudo apt install gcc-14 g++-14
+          sudo apt install libfuse-dev
         if: matrix.platform == 'ubuntu-latest'
 
       - name: Install requirements (MacOS)
@@ -90,7 +95,7 @@ jobs:
         shell: bash
         if: matrix.cc != ''
 
-      - name: Run cmake
+      - name: Build
         uses: lukka/run-cmake@v10
         with:
           configurePreset: ${{matrix.configure_preset}}
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 10590ca724a6..c9676d511b9e 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -2,6 +2,11 @@ cmake_minimum_required(VERSION 3.18)
 
 project(wfs-tools)
 
+option(BUILD_TESTS "Build the unit tests" OFF)
+if(BUILD_TESTS)
+    enable_testing()
+endif()
+
 add_subdirectory(wfslib)
 
 add_subdirectory(wfs-extract)
diff --git a/CMakePresets.json b/CMakePresets.json
index 6736eed8afe5..14d3b3098ad6 100644
--- a/CMakePresets.json
+++ b/CMakePresets.json
@@ -15,7 +15,8 @@
       "binaryDir": "${sourceDir}/build/${presetName}",
       "cacheVariables": {
         "CMAKE_TOOLCHAIN_FILE": "${sourceDir}/vcpkg/scripts/buildsystems/vcpkg.cmake",
-        "CMAKE_MODULE_PATH": "${sourceDir}/cmake"
+        "CMAKE_MODULE_PATH": "${sourceDir}/cmake",
+        "CMAKE_EXPORT_COMPILE_COMMANDS": "ON"
       }
     },
     {
@@ -35,6 +36,15 @@
       "cacheVariables": {
         "VCPKG_TARGET_TRIPLET": "$env{Platform}-windows-static"
       }
+    },
+    {
+      "name": "tests",
+      "inherits": [
+        "default"
+      ],
+      "cacheVariables": {
+        "BUILD_TESTS": "ON"
+      }
     }
   ],
   "buildPresets": [
@@ -57,6 +67,28 @@
       "name": "windows-static-release",
       "configurePreset": "windows-static",
       "configuration": "Release"
+    },
+    {
+      "name": "debug-tests",
+      "configurePreset": "tests",
+      "configuration": "Debug"
+    },
+    {
+      "name": "release-tests",
+      "configurePreset": "tests",
+      "configuration": "Release"
+    }
+  ],
+  "testPresets": [
+    {
+      "name": "run-debug-tests",
+      "configurePreset": "tests",
+      "configuration": "Debug"
+    },
+    {
+      "name": "run-release-tests",
+      "configurePreset": "tests",
+      "configuration": "Release"
     }
   ]
 }
diff --git a/README.md b/README.md
index 4f7eb7bb343a..3373667e59d6 100644
--- a/README.md
+++ b/README.md
@@ -114,7 +114,7 @@ sudo wfs-fuse /dev/sdb /mnt --otp otp.bin --seeprom seeprom.bin -o default_permi
 
 ## Build
 Requirements:
-* Visual Studio 2022 17.4+ / GCC 13+ / LLVM 17+
+* Visual Studio 2022 17.4+ / GCC 14+ / LLVM 17+
 * CMake 3.20+
 * Ninja
 
diff --git a/vcpkg.json b/vcpkg.json
index bd6a259138e9..89f0b5b6dd34 100644
--- a/vcpkg.json
+++ b/vcpkg.json
@@ -6,6 +6,7 @@
     "boost-dynamic-bitset",
     "boost-iostreams",
     "boost-program-options",
+    "catch2",
     "cryptopp"
   ]
 }
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 20cd662ede34..3a5322e3a5e1 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -40,9 +40,9 @@ void dumpdir(const std::filesystem::path& target,
       auto item = throw_if_error(item_or_error);
       if (verbose)
         std::cout << "Dumping /" << npath.generic_string() << std::endl;
-      if (item->IsDirectory()) {
+      if (item->is_directory()) {
         dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbose);
-      } else if (item->IsFile()) {
+      } else if (item->is_file()) {
         auto file = std::dynamic_pointer_cast<File>(item);
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
         size_t to_read = file->Size();
@@ -151,7 +151,7 @@ int main(int argc, char* argv[]) {
 
     // Recovery mode
     if (dump_usr_dir) {
-      auto wfs_with_usr_dir = Recovery::OpenUsrDirectoryWithoutWfsHeader(device, key);
+      auto wfs_with_usr_dir = Recovery::OpenUsrDirectoryWithoutWfsDeviceHeader(device, key);
       if (!wfs_with_usr_dir.has_value()) {
         if (wfs_with_usr_dir.error() == WfsError::kInvalidWfsVersion) {
           std::cerr
@@ -192,7 +192,7 @@ int main(int argc, char* argv[]) {
         throw WfsException(*detection_result);
       return 1;
     }
-    auto dir = Wfs(device, key).GetDirectory(dump_path);
+    auto dir = throw_if_error(WfsDevice::Open(device, key))->GetDirectory(dump_path);
     if (!dir) {
       std::cerr << "Error: Didn't find directory " << dump_path << " in wfs" << std::endl;
       return 1;
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index 2ec125187fac..930e13b7def8 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -114,7 +114,7 @@ int main(int argc, char* argv[]) {
         throw WfsException(*detection_result);
       return 1;
     }
-    auto file = Wfs(device, key).GetFile(inject_path);
+    auto file = throw_if_error(WfsDevice::Open(device, key))->GetFile(inject_path);
     if (!file) {
       std::cerr << "Error: Didn't find file " << inject_path << " in wfs" << std::endl;
       return 1;
diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index c7389e175f87..1f46c5cd3c46 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -11,7 +11,7 @@
 #include <mutex>
 #include <string>
 
-static std::shared_ptr<Wfs> wfs;
+static std::shared_ptr<WfsDevice> wfs_device;
 
 struct locked_stream {
   std::unique_ptr<File::stream> stream;
@@ -21,17 +21,17 @@ struct locked_stream {
 static int wfs_getattr(const char* path, struct stat* stbuf) {
   memset(stbuf, 0, sizeof(struct stat));
 
-  auto item = wfs->GetObject(path);
+  auto item = wfs_device->GetObject(path);
   if (!item)
     return -ENOENT;
-  if (item->IsDirectory()) {
+  if (item->is_directory()) {
     stbuf->st_mode = S_IFDIR | 0755;
     stbuf->st_nlink = 2 + std::dynamic_pointer_cast<Directory>(item)->Size();
-  } else if (item->IsLink()) {
+  } else if (item->is_link()) {
     stbuf->st_mode = S_IFLNK | 0777;
     stbuf->st_nlink = 1;
     stbuf->st_size = 0;  // TODO
-  } else if (item->IsFile()) {
+  } else if (item->is_file()) {
     stbuf->st_mode = S_IFREG | 0444;
     stbuf->st_nlink = 1;
     stbuf->st_size = std::dynamic_pointer_cast<File>(item)->Size();
@@ -47,8 +47,8 @@ static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_
   (void)offset;
   (void)fi;
 
-  auto item = wfs->GetObject(path);
-  if (!item || !item->IsDirectory())
+  auto item = wfs_device->GetObject(path);
+  if (!item || !item->is_directory())
     return -ENOENT;
 
   filler(buf, ".", NULL, 0);
@@ -62,8 +62,8 @@ static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_
 }
 
 static int wfs_open(const char* path, struct fuse_file_info* fi) {
-  auto item = wfs->GetObject(path);
-  if (!item->IsFile())
+  auto item = wfs_device->GetObject(path);
+  if (!item->is_file())
     return -ENOENT;
 
   if ((fi->flags & O_ACCMODE) != O_RDONLY)
@@ -96,8 +96,8 @@ static int wfs_read(const char* path, char* buf, size_t size, off_t offset, stru
 
 int wfs_readlink(const char* path, [[maybe_unused]] char* buf, [[maybe_unused]] size_t size) {
   // TODO
-  auto item = wfs->GetObject(path);
-  if (!item || !item->IsLink())
+  auto item = wfs_device->GetObject(path);
+  if (!item || !item->is_link())
     return -ENOENT;
 
   // TODO
@@ -229,7 +229,7 @@ int main(int argc, char* argv[]) {
         throw WfsException(*detection_result);
       return 1;
     }
-    wfs.reset(new Wfs(device, key));
+    wfs_device = throw_if_error(WfsDevice::Open(device, key));
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
     return 1;
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index f5b9af7e0c31..89fc35cc45c3 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -15,34 +15,29 @@
 #include <vector>
 
 #include <wfslib/wfslib.h>
-#include "../../wfslib/src/area.h"              // TOOD: Public header?
-#include "../../wfslib/src/free_blocks_tree.h"  // TOOD: Public header?
+#include "../../wfslib/src/free_blocks_tree.h"   // TOOD: Public header?
+#include "../../wfslib/src/quota_area.h"         // TOOD: Public header?
+#include "../../wfslib/src/transactions_area.h"  // TOOD: Public header?
 
 std::string inline prettify_path(const std::filesystem::path& path) {
   return "/" + path.generic_string();
 }
 
-void dumpArea(int depth, const std::filesystem::path& path, const std::shared_ptr<Area>& area) {
+void quotaInfo(int depth, const std::filesystem::path& path, const std::shared_ptr<QuotaArea>& quota) {
   std::string padding(depth, '\t');
-  std::cout << std::format("{}Area {} [0x{:08x}-0x{:08x}]:\n", padding, prettify_path(path), area->BlockNumber(),
-                           area->AbsoluteBlockNumber(area->BlocksCount()));
+  std::cout << std::format("{}Area {} [0x{:08x}-0x{:08x}]:\n", padding, prettify_path(path),
+                           quota->device_block_number(), quota->to_area_block_number(quota->blocks_count()));
 
   padding += '\t';
-  std::shared_ptr<FreeBlocksAllocator> allocator = throw_if_error(area->GetFreeBlocksAllocator());
+  std::shared_ptr<FreeBlocksAllocator> allocator = throw_if_error(quota->GetFreeBlocksAllocator());
   FreeBlocksTree tree(allocator.get());
   auto* allocator_header = EPTree(allocator.get()).extra_header();
 
   std::cout << std::format("{}Free blocks: 0x{:08x}\n", padding, allocator_header->free_blocks_count.value());
   std::cout << std::format("{}Free metadata blocks: 0x{:08x}\n", padding,
-                           allocator_header->free_metadata_blocks_count.value());
+                           quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
   std::cout << std::format("{}Free metadata block: 0x{:08x}\n", padding,
-                           area->AbsoluteBlockNumber(allocator_header->free_metadata_block.value()));
-
-  if (depth == 0) {
-    auto transactions_area = throw_if_error(area->GetTransactionsArea1());
-    std::cout << std::format("{}Transactions area [0x{:08x}-0x{:08x}]\n", padding, transactions_area->BlockNumber(),
-                             transactions_area->AbsoluteBlockNumber(transactions_area->BlocksCount()));
-  }
+                           quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
 
   std::vector<FreeBlocksRangeInfo> ranges;
   for (const auto& extent : tree) {
@@ -55,22 +50,22 @@ void dumpArea(int depth, const std::filesystem::path& path, const std::shared_pt
   std::cout << std::format("{}Free ranges:\n", padding);
   padding += '\t';
   for (const auto& range : ranges) {
-    std::cout << std::format("{}[0x{:08x}-0x{:08x}]\n", padding, area->AbsoluteBlockNumber(range.block_number),
-                             area->AbsoluteBlockNumber(range.block_number + range.blocks_count));
+    std::cout << std::format("{}[0x{:08x}-0x{:08x}]\n", padding, quota->to_device_block_number(range.block_number),
+                             quota->to_device_block_number(range.block_number + range.blocks_count));
   }
 }
 
-void dumpdir(int depth, const std::shared_ptr<Directory>& dir, const std::filesystem::path& path) {
-  if (dir->IsQuota()) {
-    dumpArea(depth, path, dir->area());
+void dirInfo(int depth, const std::shared_ptr<Directory>& dir, const std::filesystem::path& path) {
+  if (dir->is_quota()) {
+    quotaInfo(depth, path, dir->quota());
     depth += 1;
   }
   for (auto [name, item_or_error] : *dir) {
     auto const npath = path / name;
     try {
       auto item = throw_if_error(item_or_error);
-      if (item->IsDirectory())
-        dumpdir(depth, std::dynamic_pointer_cast<Directory>(item), npath);
+      if (item->is_directory())
+        dirInfo(depth, std::dynamic_pointer_cast<Directory>(item), npath);
     } catch (const WfsException& e) {
       std::cout << std::format("Error: Failed to dump {} ({})\n", prettify_path(npath), e.what());
     }
@@ -156,8 +151,12 @@ int main(int argc, char* argv[]) {
         throw WfsException(*detection_result);
       return 1;
     }
+    auto wfs_device = throw_if_error(WfsDevice::Open(device, key));
     std::cout << "Allocator state:" << std::endl;
-    dumpdir(0, throw_if_error(Wfs(device, key).GetRootArea()->GetRootDirectory()), {});
+    auto transactions_area = throw_if_error(wfs_device->GetTransactionsArea());
+    std::cout << std::format("Transactions area [0x{:08x}-0x{:08x}]\n", transactions_area->device_block_number(),
+                             transactions_area->to_device_blocks_count(transactions_area->blocks_count()));
+    dirInfo(0, throw_if_error(wfs_device->GetRootDirectory()), {});
     std::cout << "Done!" << std::endl;
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index cf5f475f73e7..328c1992ef87 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -17,9 +17,9 @@
 #include <wfslib/blocks_device.h>
 #include <wfslib/wfslib.h>
 // TOOD: Public header?
-#include "../../wfslib/src/area.h"
 #include "../../wfslib/src/device_encryption.h"
 #include "../../wfslib/src/free_blocks_tree.h"
+#include "../../wfslib/src/quota_area.h"
 
 class ReencryptorBlocksDevice final : public BlocksDevice {
  public:
@@ -74,11 +74,11 @@ std::string inline prettify_path(const std::filesystem::path& path) {
 }
 
 void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::path& path, bool shadow = false) {
-  if (!shadow && dir->IsQuota()) {
+  if (!shadow && dir->is_quota()) {
     // It is an area, iterate its allocator
-    auto area = dir->area();
+    auto quota = dir->quota();
     try {
-      auto allocator = throw_if_error(area->GetFreeBlocksAllocator());
+      auto allocator = throw_if_error(quota->GetFreeBlocksAllocator());
       FreeBlocksTree tree(allocator.get());
       for ([[maybe_unused]] const auto& extent : tree) {
       }
@@ -87,33 +87,23 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
                                e.what());
     }
     try {
-      exploreDir(throw_if_error(area->GetShadowDirectory1()), path / ".shadow_dir_1", true);
+      exploreDir(throw_if_error(quota->GetShadowDirectory1()), path / ".shadow_dir_1", true);
     } catch (const WfsException& e) {
       std::cout << std::format("Error: Failed to explore {} shadow dir 12 ({})\n", prettify_path(path), e.what());
     }
     try {
-      exploreDir(throw_if_error(area->GetShadowDirectory2()), path / ".shadow_dir_2", true);
+      exploreDir(throw_if_error(quota->GetShadowDirectory2()), path / ".shadow_dir_2", true);
     } catch (const WfsException& e) {
       std::cout << std::format("Error: Failed to explore {} shadow dir 2 ({})\n", prettify_path(path), e.what());
     }
-    try {
-      throw_if_error(area->GetTransactionsArea1());
-    } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to explore {} transactions area 1 ({})\n", prettify_path(path), e.what());
-    }
-    try {
-      throw_if_error(area->GetTransactionsArea2());
-    } catch (const WfsException& e) {
-      std::cout << std::format("Error: Failed to explore {} transactions area 2 ({})\n", prettify_path(path), e.what());
-    }
   }
   for (auto [name, item_or_error] : *dir) {
     auto const npath = path / name;
     try {
       auto item = throw_if_error(item_or_error);
-      if (item->IsDirectory())
+      if (item->is_directory())
         exploreDir(std::dynamic_pointer_cast<Directory>(item), npath);
-      else if (item->IsFile()) {
+      else if (item->is_file()) {
         auto file = std::dynamic_pointer_cast<File>(item);
         size_t to_read = file->Size();
         File::stream stream(file);
@@ -134,6 +124,19 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
   }
 }
 
+void exploreTransactions(const std::shared_ptr<WfsDevice>& wfs_device) {
+  try {
+    throw_if_error(wfs_device->GetTransactionsArea(false));
+  } catch (const WfsException& e) {
+    std::cout << std::format("Error: Failed to explore transactions area 1 ({})\n", e.what());
+  }
+  try {
+    throw_if_error(wfs_device->GetTransactionsArea(true));
+  } catch (const WfsException& e) {
+    std::cout << std::format("Error: Failed to explore transactions area 2 ({})\n", e.what());
+  }
+}
+
 std::optional<std::vector<std::byte>> get_key(std::string type,
                                               std::optional<std::string> otp_path,
                                               std::optional<std::string> seeprom_path) {
@@ -247,7 +250,10 @@ int main(int argc, char* argv[]) {
 
     std::cout << "Exploring blocks..." << std::endl;
     auto reencryptor = std::make_shared<ReencryptorBlocksDevice>(input_device, input_key);
-    exploreDir(throw_if_error(Wfs(reencryptor).GetRootArea()->GetRootDirectory()), {});
+
+    auto wfs_device = throw_if_error(WfsDevice::Open(reencryptor));
+    exploreTransactions(wfs_device);
+    exploreDir(throw_if_error(wfs_device->GetRootDirectory()), {});
     std::cout << std::format("Found {} blocks! Reencrypting...\n", reencryptor->blocks().size());
     reencryptor->Reencrypt(std::make_shared<ReencryptorBlocksDevice>(output_device, output_key));
     std::cout << "Done!" << std::endl;
diff --git a/wfslib b/wfslib
index 184baf87230a..fb4fd2b1fd16 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 184baf87230adcb65dece8d6e243f89a6a303262
+Subproject commit fb4fd2b1fd16276b62438661fc6992f781d8e394
