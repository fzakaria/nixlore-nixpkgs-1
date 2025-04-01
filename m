From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/72] wfs-info: print information about transactions area
Date: Tue, 01 Apr 2025 12:37:04 +0000
Message-ID: <395161.patch.f888a6cd7ab3@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/f888a6cd7ab35d2b7d1600df934164e67a970524
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-info/src/main.cpp | 6 ++++++
 wfslib                | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 17a363779176..1dda89284b3f 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -38,6 +38,12 @@ void dumpArea(int depth, const std::filesystem::path& path, const std::shared_pt
                            area->AbsoluteBlockNumber(allocator->header()->free_metadata_block.value()));
   std::cout << std::format("{}Unknown: 0x{:08x}\n", padding, allocator->header()->unknown.value());
 
+  if (depth == 0) {
+    auto transactions_area = throw_if_error(area->GetTransactionsArea1());
+    std::cout << std::format("{}Transactions area [0x{:08x}-0x{:08x}]\n", padding, transactions_area->BlockNumber(),
+                             transactions_area->AbsoluteBlockNumber(transactions_area->BlocksCount()));
+  }
+
   std::map<uint32_t, uint32_t> free_ranges;
   for (const auto& [tree_block_number, free_tree] : allocator->tree()) {
     int size = 0;
diff --git a/wfslib b/wfslib
index 50bf97effc0a..f386ff0c1610 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 50bf97effc0a1ffb963fe4d71b3bb781bd432454
+Subproject commit f386ff0c161002788ed4805125e677663a6e14ae
