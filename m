From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/72] Changes for tree nodes allocator (#29)
Date: Tue, 01 Apr 2025 12:37:09 +0000
Message-ID: <395161.patch.99fc1994e484@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/99fc1994e4847f084dd187bd85d4a74c49f45345
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-info/src/main.cpp        | 17 ++++++++---------
 wfs-reencryptor/src/main.cpp |  4 ++--
 wfslib                       |  2 +-
 3 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 24976a9ece3f..34f9f13099f5 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -15,8 +15,8 @@
 #include <vector>
 
 #include <wfslib/wfslib.h>
-#include "../../wfslib/src/area.h"                   // TOOD: Public header?
-#include "../../wfslib/src/free_blocks_allocator.h"  // TOOD: Public header?
+#include "../../wfslib/src/area.h"                        // TOOD: Public header?
+#include "../../wfslib/src/free_blocks_allocator_tree.h"  // TOOD: Public header?
 
 std::string inline prettify_path(const std::filesystem::path& path) {
   return "/" + path.generic_string();
@@ -24,19 +24,18 @@ std::string inline prettify_path(const std::filesystem::path& path) {
 
 constexpr int blocks_counts[] = {0, 3, 6, 10, 14, 18, 22, 26};
 
-void dumpArea(int depth, const std::filesystem::path& path, const std::shared_ptr<const Area>& area) {
+void dumpArea(int depth, const std::filesystem::path& path, const std::shared_ptr<Area>& area) {
   std::string padding(depth, '\t');
   std::cout << std::format("{}Area {} [0x{:08x}-0x{:08x}]:\n", padding, prettify_path(path), area->BlockNumber(),
                            area->AbsoluteBlockNumber(area->BlocksCount()));
 
   padding += '\t';
-  auto allocator = throw_if_error(area->GetFreeBlocksAllocator());
-  std::cout << std::format("{}Free blocks: 0x{:08x}\n", padding, allocator->header()->free_blocks_count.value());
+  std::shared_ptr<const FreeBlocksAllocator> allocator = throw_if_error(area->GetFreeBlocksAllocator());
+  std::cout << std::format("{}Free blocks: 0x{:08x}\n", padding, allocator->extra_header()->free_blocks_count.value());
   std::cout << std::format("{}Free metadata blocks: 0x{:08x}\n", padding,
-                           allocator->header()->free_metadata_blocks_count.value());
+                           allocator->extra_header()->free_metadata_blocks_count.value());
   std::cout << std::format("{}Free metadata block: 0x{:08x}\n", padding,
-                           area->AbsoluteBlockNumber(allocator->header()->free_metadata_block.value()));
-  std::cout << std::format("{}Unknown: 0x{:08x}\n", padding, allocator->header()->unknown.value());
+                           area->AbsoluteBlockNumber(allocator->extra_header()->free_metadata_block.value()));
 
   if (depth == 0) {
     auto transactions_area = throw_if_error(area->GetTransactionsArea1());
@@ -45,7 +44,7 @@ void dumpArea(int depth, const std::filesystem::path& path, const std::shared_pt
   }
 
   std::map<uint32_t, uint32_t> free_ranges;
-  for (const auto& [tree_block_number, free_tree] : allocator->tree()) {
+  for (const auto& [tree_block_number, free_tree] : *allocator) {
     int size = 0;
     for (const auto& free_tree_per_size : free_tree) {
       for (const auto& [block_number, blocks_count] : free_tree_per_size) {
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index ee546bc69147..00ec88223588 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -19,7 +19,7 @@
 // TOOD: Public header?
 #include "../../wfslib/src/area.h"
 #include "../../wfslib/src/device_encryption.h"
-#include "../../wfslib/src/free_blocks_allocator.h"
+#include "../../wfslib/src/free_blocks_allocator_tree.h"
 
 class ReencryptorBlocksDevice final : public BlocksDevice {
  public:
@@ -79,7 +79,7 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
     auto area = dir->area();
     try {
       auto allocator = throw_if_error(area->GetFreeBlocksAllocator());
-      for (const auto& [tree_block_number, free_tree] : allocator->tree()) {
+      for (const auto& [tree_block_number, free_tree] : *allocator) {
         for (const auto& free_tree_per_size : free_tree) {
           for (const auto& [block_number, blocks_count] : free_tree_per_size) {
             std::ignore = block_number;
diff --git a/wfslib b/wfslib
index e7ffec2154b6..56c34e781ef6 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit e7ffec2154b61459ae0fde5a5581186d6ae1ab17
+Subproject commit 56c34e781ef691b2f0830e7135fbf50a26bbed81
