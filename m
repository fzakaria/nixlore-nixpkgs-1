From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/72] wfs-info: fix quota range and rename area -> quota
Date: Tue, 01 Apr 2025 12:37:18 +0000
Message-ID: <395161.patch.46c62ed90606@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/46c62ed9060696d36ccf985c4058a3adedac4c58
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-info/src/main.cpp | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 23f07db266fa..f459a8f632f3 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -24,8 +24,8 @@ std::string inline prettify_path(const std::filesystem::path& path) {
 
 void quotaInfo(int depth, const std::filesystem::path& path, const std::shared_ptr<QuotaArea>& quota) {
   std::string padding(depth, '\t');
-  std::println("{}Area {} [0x{:08x}-0x{:08x}]:", padding, prettify_path(path), quota->device_block_number(),
-               quota->to_area_block_number(quota->blocks_count()));
+  std::println("{}Quota {} [0x{:08x}-0x{:08x}]:", padding, prettify_path(path), quota->device_block_number(),
+               quota->to_device_block_number(quota->blocks_count()));
 
   padding += '\t';
   std::shared_ptr<FreeBlocksAllocator> allocator = throw_if_error(quota->GetFreeBlocksAllocator());
@@ -152,7 +152,7 @@ int main(int argc, char* argv[]) {
     auto wfs_device = throw_if_error(WfsDevice::Open(device, key));
     std::println("Allocator state:");
     auto transactions_area = throw_if_error(wfs_device->GetTransactionsArea());
-    std::println("Transactions area [0x{:08x}-0x{:08x}]", transactions_area->device_block_number(),
+    std::println("Transactions [0x{:08x}-0x{:08x}]", transactions_area->device_block_number(),
                  transactions_area->to_device_blocks_count(transactions_area->blocks_count()));
     dirInfo(0, throw_if_error(wfs_device->GetRootDirectory()), {});
     std::println("Done!");
