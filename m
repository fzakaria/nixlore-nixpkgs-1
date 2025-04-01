From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/72] wfs-reencryptor: better progress printing (#63)
Date: Tue, 01 Apr 2025 12:37:29 +0000
Message-ID: <395161.patch.773c9ddbe87a@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/773c9ddbe87a4b3c1d670a4ce80b4c4d9242bd44
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-reencryptor/src/main.cpp | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 7289ba2aeb7e..c931eb723e96 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -64,6 +64,7 @@ class ReencryptorBlocksDevice final : public BlocksDevice {
   void Reencrypt(std::shared_ptr<BlocksDevice> output_device) {
     auto total_bytes = bytes_count();
     size_t bytes_so_far = 0;
+    size_t blocks_so_far = 0;
     for (const auto& [block_number, info] : blocks_) {
       std::vector<std::byte> data(info.data_size, std::byte{0});
       BlocksDevice::ReadBlock(block_number, info.size_in_blocks, data, {}, info.iv, info.encrypted,
@@ -71,8 +72,10 @@ class ReencryptorBlocksDevice final : public BlocksDevice {
       output_device->WriteBlock(block_number, info.size_in_blocks, data, {}, info.iv, info.encrypted,
                                 /*recalculate_hash=*/false);
       bytes_so_far += info.data_size;
-      std::print("Reencrypting: {: 6.2f}/{:.2f} GB [{:.2f}%]\r", static_cast<double>(bytes_so_far) / kBytesPerGB,
-                 static_cast<double>(total_bytes) / kBytesPerGB, static_cast<double>(bytes_so_far) / total_bytes * 100);
+      blocks_so_far++;
+      std::print("Reencrypting: {: 8}/{} blocks | {: 6.2f}/{:.2f} GB [{:.2f}%]\r", blocks_so_far, blocks_.size(),
+                 static_cast<double>(bytes_so_far) / kBytesPerGB, static_cast<double>(total_bytes) / kBytesPerGB,
+                 static_cast<double>(bytes_so_far) / total_bytes * 100);
     }
   }
 
@@ -284,6 +287,7 @@ int main(int argc, char* argv[]) {
     std::println("");
     std::println("Done!");
   } catch (std::exception& e) {
+    std::println("");
     std::println(std::cerr, "Error: {}", e.what());
     return 1;
   }
