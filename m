From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/72] Update wfslib (#60)
Date: Tue, 01 Apr 2025 12:37:28 +0000
Message-ID: <395161.patch.edf9fa53bda2@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/edf9fa53bda2770878b25f581548a6ba4112ca5c
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* update wfslib

* fix

* fix fyse

* clean

* update again

* rename item to entry

* Update yml

* rename item to entry in fuse too

* update
---
 .github/workflows/build.yml  | 22 +++++++++++-----------
 wfs-extract/src/main.cpp     | 12 ++++++------
 wfs-fuse/src/main.cpp        | 30 +++++++++++++++---------------
 wfs-info/src/main.cpp        | 25 ++++++++++++-------------
 wfs-reencryptor/src/main.cpp | 12 ++++++------
 wfslib                       |  2 +-
 6 files changed, 51 insertions(+), 52 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 132bd358c849..3fb1bc6429c2 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -11,6 +11,10 @@ on:
     # Every week
     - cron: "0 0 * * 0"
 
+env:
+  LLVM_VERSION: 19
+  GCC_VERSION: 14
+
 jobs:
   build:
     strategy:
@@ -21,8 +25,8 @@ jobs:
             configure_preset: "static"
             build_preset: "static-release"
             release_name: "linux-x86-64"
-            cc: "gcc-14"
-            cxx: "g++-14"
+            cc: "gcc-$GCC_VERSION"
+            cxx: "g++-$GCC_VERSION"
 
           - platform: windows-latest
             configure_preset: "windows-static"
@@ -59,28 +63,24 @@ jobs:
 
       - name: Install requirements
         run: |
-          # Temporary until gcc-14 is officialy released and available on the runner
           sudo add-apt-repository "deb http://archive.ubuntu.com/ubuntu/ noble main universe"
           sudo apt update
-          sudo apt install gcc-14 g++-14
+          sudo apt install gcc-$GCC_VERSION g++-$GCC_VERSION
           sudo apt install libfuse-dev
         if: matrix.platform == 'ubuntu-latest'
     
       - name: Brew python fix
         run: |
-          # Temporary fix, see https://github.com/actions/setup-python/issues/577
-          rm /usr/local/bin/2to3 || true
-          rm /usr/local/bin/idle3 || true
-          rm /usr/local/bin/pydoc3 || true
-          rm /usr/local/bin/python3 || true
-          rm /usr/local/bin/python3-config || true
+          # Temporary fix, see https://github.com/actions/runner-images/issues/9966
+          brew install --overwrite python@3.12
+          brew install --overwrite python@3.13
         shell: bash
         if: matrix.platform == 'macos-13'
 
       - name: Install requirements (MacOS)
         run: |
           brew update
-          brew install llvm
+          brew install llvm@$LLVM_VERSION
           brew install macfuse
           # Hack to properly target the os libcxx dynlib
           sed -i '' '/^#define _LIBCPP_HAS_NO_VENDOR_AVAILABILITY_ANNOTATIONS/d' "$(brew --prefix llvm)"/include/c++/v1/__config_site
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index e5e41a60c0bf..2eb58791a9fe 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -34,16 +34,16 @@ void dumpdir(const std::filesystem::path& target,
       return;
     }
   }
-  for (auto [name, item_or_error] : *dir) {
+  for (auto [name, entry_or_error] : *dir) {
     auto const npath = path / name;
     try {
-      auto item = throw_if_error(item_or_error);
+      auto entry = throw_if_error(entry_or_error);
       if (verbose)
         std::println("Dumping /{}", npath.generic_string());
-      if (item->is_directory()) {
-        dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbose);
-      } else if (item->is_file()) {
-        auto file = std::dynamic_pointer_cast<File>(item);
+      if (entry->is_directory()) {
+        dumpdir(target, std::dynamic_pointer_cast<Directory>(entry), npath, verbose);
+      } else if (entry->is_file()) {
+        auto file = std::dynamic_pointer_cast<File>(entry);
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
         size_t to_read = file->Size();
         File::stream stream(file);
diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index e484c2cad1d7..44a4762624a8 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -21,20 +21,20 @@ struct locked_stream {
 static int wfs_getattr(const char* path, struct stat* stbuf) {
   memset(stbuf, 0, sizeof(struct stat));
 
-  auto item = g_wfs_device->GetObject(path);
-  if (!item)
+  auto entry = g_wfs_device->GetEntry(path);
+  if (!entry)
     return -ENOENT;
-  if (item->is_directory()) {
+  if (entry->is_directory()) {
     stbuf->st_mode = S_IFDIR | 0755;
-    stbuf->st_nlink = 2 + std::dynamic_pointer_cast<Directory>(item)->Size();
-  } else if (item->is_link()) {
+    stbuf->st_nlink = 2 + std::dynamic_pointer_cast<Directory>(entry)->size();
+  } else if (entry->is_link()) {
     stbuf->st_mode = S_IFLNK | 0777;
     stbuf->st_nlink = 1;
     stbuf->st_size = 0;  // TODO
-  } else if (item->is_file()) {
+  } else if (entry->is_file()) {
     stbuf->st_mode = S_IFREG | 0444;
     stbuf->st_nlink = 1;
-    stbuf->st_size = std::dynamic_pointer_cast<File>(item)->Size();
+    stbuf->st_size = std::dynamic_pointer_cast<File>(entry)->Size();
   } else {
     // Should not happen
     return -ENOENT;
@@ -47,14 +47,14 @@ static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_
   (void)offset;
   (void)fi;
 
-  auto item = g_wfs_device->GetObject(path);
-  if (!item || !item->is_directory())
+  auto entry = g_wfs_device->GetEntry(path);
+  if (!entry || !entry->is_directory())
     return -ENOENT;
 
   filler(buf, ".", NULL, 0);
   filler(buf, "..", NULL, 0);
 
-  for (auto [name, subitem] : *std::dynamic_pointer_cast<Directory>(item)) {
+  for (auto [name, subentry] : *std::dynamic_pointer_cast<Directory>(entry)) {
     filler(buf, name.c_str(), NULL, 0);
   }
 
@@ -62,15 +62,15 @@ static int wfs_readdir(const char* path, void* buf, fuse_fill_dir_t filler, off_
 }
 
 static int wfs_open(const char* path, struct fuse_file_info* fi) {
-  auto item = g_wfs_device->GetObject(path);
-  if (!item->is_file())
+  auto entry = g_wfs_device->GetEntry(path);
+  if (!entry->is_file())
     return -ENOENT;
 
   if ((fi->flags & O_ACCMODE) != O_RDONLY)
     return -EACCES;
 
   fi->fh = reinterpret_cast<uint64_t>(
-      new locked_stream{std::unique_ptr<File::stream>(new File::stream(std::dynamic_pointer_cast<File>(item))), {}});
+      new locked_stream{std::unique_ptr<File::stream>(new File::stream(std::dynamic_pointer_cast<File>(entry))), {}});
 
   return 0;
 }
@@ -96,8 +96,8 @@ static int wfs_read(const char* path, char* buf, size_t size, off_t offset, stru
 
 int wfs_readlink(const char* path, [[maybe_unused]] char* buf, [[maybe_unused]] size_t size) {
   // TODO
-  auto item = g_wfs_device->GetObject(path);
-  if (!item || !item->is_link())
+  auto entry = g_wfs_device->GetEntry(path);
+  if (!entry || !entry->is_link())
     return -ENOENT;
 
   // TODO
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index f459a8f632f3..f3f9d8549f2d 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -7,7 +7,6 @@
 
 #include <boost/program_options.hpp>
 #include <filesystem>
-#include <fstream>
 #include <iostream>
 #include <memory>
 #include <print>
@@ -24,8 +23,8 @@ std::string inline prettify_path(const std::filesystem::path& path) {
 
 void quotaInfo(int depth, const std::filesystem::path& path, const std::shared_ptr<QuotaArea>& quota) {
   std::string padding(depth, '\t');
-  std::println("{}Quota {} [0x{:08x}-0x{:08x}]:", padding, prettify_path(path), quota->device_block_number(),
-               quota->to_device_block_number(quota->blocks_count()));
+  std::println("{}Quota {} [0x{:08x}-0x{:08x}]:", padding, prettify_path(path), quota->physical_block_number(),
+               quota->to_physical_block_number(quota->blocks_count()));
 
   padding += '\t';
   std::shared_ptr<FreeBlocksAllocator> allocator = throw_if_error(quota->GetFreeBlocksAllocator());
@@ -34,9 +33,9 @@ void quotaInfo(int depth, const std::filesystem::path& path, const std::shared_p
 
   std::println("{}Free blocks: 0x{:08x}", padding, allocator_header->free_blocks_count.value());
   std::println("{}Free metadata blocks: 0x{:08x}", padding,
-               quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
+               quota->to_physical_blocks_count(allocator_header->free_blocks_cache_count.value()));
   std::println("{}Free metadata block: 0x{:08x}", padding,
-               quota->to_device_block_number(allocator_header->free_blocks_cache_count.value()));
+               quota->to_physical_block_number(allocator_header->free_blocks_cache.value()));
 
   std::vector<FreeBlocksRangeInfo> ranges;
   for (const auto& extent : tree) {
@@ -49,8 +48,8 @@ void quotaInfo(int depth, const std::filesystem::path& path, const std::shared_p
   std::println("{}Free ranges:", padding);
   padding += '\t';
   for (const auto& range : ranges) {
-    std::println("{}[0x{:08x}-0x{:08x}]", padding, quota->to_device_block_number(range.block_number),
-                 quota->to_device_block_number(range.block_number + range.blocks_count));
+    std::println("{}[0x{:08x}-0x{:08x}]", padding, quota->to_physical_block_number(range.block_number),
+                 quota->to_physical_block_number(range.block_number + range.blocks_count));
   }
 }
 
@@ -59,12 +58,12 @@ void dirInfo(int depth, const std::shared_ptr<Directory>& dir, const std::filesy
     quotaInfo(depth, path, dir->quota());
     depth += 1;
   }
-  for (auto [name, item_or_error] : *dir) {
+  for (auto [name, entry_or_error] : *dir) {
     auto const npath = path / name;
     try {
-      auto item = throw_if_error(item_or_error);
-      if (item->is_directory())
-        dirInfo(depth, std::dynamic_pointer_cast<Directory>(item), npath);
+      auto entry = throw_if_error(entry_or_error);
+      if (entry->is_directory())
+        dirInfo(depth, std::dynamic_pointer_cast<Directory>(entry), npath);
     } catch (const WfsException& e) {
       std::println(std::cerr, "Error: Failed to dump {} ({})", prettify_path(npath), e.what());
     }
@@ -152,8 +151,8 @@ int main(int argc, char* argv[]) {
     auto wfs_device = throw_if_error(WfsDevice::Open(device, key));
     std::println("Allocator state:");
     auto transactions_area = throw_if_error(wfs_device->GetTransactionsArea());
-    std::println("Transactions [0x{:08x}-0x{:08x}]", transactions_area->device_block_number(),
-                 transactions_area->to_device_blocks_count(transactions_area->blocks_count()));
+    std::println("Transactions [0x{:08x}-0x{:08x}]", transactions_area->physical_block_number(),
+                 transactions_area->to_physical_blocks_count(transactions_area->blocks_count()));
     dirInfo(0, throw_if_error(wfs_device->GetRootDirectory()), {});
     std::println("Done!");
   } catch (std::exception& e) {
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 91c087a88dc0..7289ba2aeb7e 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -122,15 +122,15 @@ void exploreDir(const ReencryptorBlocksDevice* reencryptor,
     }
   }
   updateExploreStatus(reencryptor, prettify_path(path));
-  for (auto [name, item_or_error] : *dir) {
+  for (auto [name, entry_or_error] : *dir) {
     auto const npath = path / name;
     try {
-      auto item = throw_if_error(item_or_error);
-      if (item->is_directory())
-        exploreDir(reencryptor, std::dynamic_pointer_cast<Directory>(item), npath);
-      else if (item->is_file()) {
+      auto entry = throw_if_error(entry_or_error);
+      if (entry->is_directory())
+        exploreDir(reencryptor, std::dynamic_pointer_cast<Directory>(entry), npath);
+      else if (entry->is_file()) {
         updateExploreStatus(reencryptor, prettify_path(npath));
-        auto file = std::dynamic_pointer_cast<File>(item);
+        auto file = std::dynamic_pointer_cast<File>(entry);
         size_t to_read = file->Size();
         File::stream stream(file);
         std::array<char, 0x2000> data;
diff --git a/wfslib b/wfslib
index fb4fd2b1fd16..4f95c825cc1b 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit fb4fd2b1fd16276b62438661fc6992f781d8e394
+Subproject commit 4f95c825cc1b406d2df848ab5cb971f80fa0c3d5
