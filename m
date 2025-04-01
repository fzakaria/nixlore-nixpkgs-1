From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/72] update utilities with new FreeBlocksAllocator (#33)
Date: Tue, 01 Apr 2025 12:37:11 +0000
Message-ID: <395161.patch.cbf09afbb016@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/cbf09afbb016a19889eaff273631005dc7c51def
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-info/src/main.cpp        | 53 +++++++++++++-----------------------
 wfs-reencryptor/src/main.cpp | 11 ++------
 wfslib                       |  2 +-
 3 files changed, 23 insertions(+), 43 deletions(-)

diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 34f9f13099f5..f5b9af7e0c31 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -15,27 +15,28 @@
 #include <vector>
 
 #include <wfslib/wfslib.h>
-#include "../../wfslib/src/area.h"                        // TOOD: Public header?
-#include "../../wfslib/src/free_blocks_allocator_tree.h"  // TOOD: Public header?
+#include "../../wfslib/src/area.h"              // TOOD: Public header?
+#include "../../wfslib/src/free_blocks_tree.h"  // TOOD: Public header?
 
 std::string inline prettify_path(const std::filesystem::path& path) {
   return "/" + path.generic_string();
 }
 
-constexpr int blocks_counts[] = {0, 3, 6, 10, 14, 18, 22, 26};
-
 void dumpArea(int depth, const std::filesystem::path& path, const std::shared_ptr<Area>& area) {
   std::string padding(depth, '\t');
   std::cout << std::format("{}Area {} [0x{:08x}-0x{:08x}]:\n", padding, prettify_path(path), area->BlockNumber(),
                            area->AbsoluteBlockNumber(area->BlocksCount()));
 
   padding += '\t';
-  std::shared_ptr<const FreeBlocksAllocator> allocator = throw_if_error(area->GetFreeBlocksAllocator());
-  std::cout << std::format("{}Free blocks: 0x{:08x}\n", padding, allocator->extra_header()->free_blocks_count.value());
+  std::shared_ptr<FreeBlocksAllocator> allocator = throw_if_error(area->GetFreeBlocksAllocator());
+  FreeBlocksTree tree(allocator.get());
+  auto* allocator_header = EPTree(allocator.get()).extra_header();
+
+  std::cout << std::format("{}Free blocks: 0x{:08x}\n", padding, allocator_header->free_blocks_count.value());
   std::cout << std::format("{}Free metadata blocks: 0x{:08x}\n", padding,
-                           allocator->extra_header()->free_metadata_blocks_count.value());
+                           allocator_header->free_metadata_blocks_count.value());
   std::cout << std::format("{}Free metadata block: 0x{:08x}\n", padding,
-                           area->AbsoluteBlockNumber(allocator->extra_header()->free_metadata_block.value()));
+                           area->AbsoluteBlockNumber(allocator_header->free_metadata_block.value()));
 
   if (depth == 0) {
     auto transactions_area = throw_if_error(area->GetTransactionsArea1());
@@ -43,35 +44,19 @@ void dumpArea(int depth, const std::filesystem::path& path, const std::shared_pt
                              transactions_area->AbsoluteBlockNumber(transactions_area->BlocksCount()));
   }
 
-  std::map<uint32_t, uint32_t> free_ranges;
-  for (const auto& [tree_block_number, free_tree] : *allocator) {
-    int size = 0;
-    for (const auto& free_tree_per_size : free_tree) {
-      for (const auto& [block_number, blocks_count] : free_tree_per_size) {
-        free_ranges[area->AbsoluteBlockNumber(block_number)] =
-            area->AbsoluteBlockNumber(block_number + (static_cast<int>(blocks_count) + 1) * (1 << blocks_counts[size]));
-      }
-      ++size;
-    }
-  }
-  // Coalesce
-  auto current = free_ranges.begin();
-  while (current != free_ranges.end()) {
-    auto next = current;
-    ++next;
-    if (next == free_ranges.end())
-      break;
-    if (current->second == next->first) {
-      current->second = next->second;
-      free_ranges.erase(next);
-    } else {
-      ++current;
-    }
+  std::vector<FreeBlocksRangeInfo> ranges;
+  for (const auto& extent : tree) {
+    if (!ranges.empty() && ranges.back().block_number + ranges.back().blocks_count == extent.block_number())
+      ranges.back().blocks_count += extent.blocks_count();
+    else
+      ranges.push_back({extent.block_number(), extent.blocks_count()});
   }
+
   std::cout << std::format("{}Free ranges:\n", padding);
   padding += '\t';
-  for (const auto& [start_block, end_block] : free_ranges) {
-    std::cout << std::format("{}[0x{:08x}-0x{:08x}]\n", padding, start_block, end_block);
+  for (const auto& range : ranges) {
+    std::cout << std::format("{}[0x{:08x}-0x{:08x}]\n", padding, area->AbsoluteBlockNumber(range.block_number),
+                             area->AbsoluteBlockNumber(range.block_number + range.blocks_count));
   }
 }
 
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 00ec88223588..cf5f475f73e7 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -19,7 +19,7 @@
 // TOOD: Public header?
 #include "../../wfslib/src/area.h"
 #include "../../wfslib/src/device_encryption.h"
-#include "../../wfslib/src/free_blocks_allocator_tree.h"
+#include "../../wfslib/src/free_blocks_tree.h"
 
 class ReencryptorBlocksDevice final : public BlocksDevice {
  public:
@@ -79,13 +79,8 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
     auto area = dir->area();
     try {
       auto allocator = throw_if_error(area->GetFreeBlocksAllocator());
-      for (const auto& [tree_block_number, free_tree] : *allocator) {
-        for (const auto& free_tree_per_size : free_tree) {
-          for (const auto& [block_number, blocks_count] : free_tree_per_size) {
-            std::ignore = block_number;
-            std::ignore = blocks_count;
-          }
-        }
+      FreeBlocksTree tree(allocator.get());
+      for ([[maybe_unused]] const auto& extent : tree) {
       }
     } catch (const WfsException& e) {
       std::cout << std::format("Error: Failed to explore {} free blocks allocator ({})\n", prettify_path(path),
diff --git a/wfslib b/wfslib
index 7a30a228d232..5c1a0591e387 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 7a30a228d2321abe3538f3e8bd14528f8a82a373
+Subproject commit 5c1a0591e38780e709ad9073106ed89e231b76b5
