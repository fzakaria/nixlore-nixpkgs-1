From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/72] Reencrypt transactions area too (#28)
Date: Tue, 01 Apr 2025 12:37:01 +0000
Message-ID: <395161.patch.cc1eacc86125@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/cc1eacc86125aa1c69d347d74a05a39f9ed0bbb4
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-reencryptor/src/main.cpp | 30 ++++++++++++++++++------------
 wfslib                       |  2 +-
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 03dd37aea7d5..aa33b0dd95af 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -93,19 +93,25 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
       std::cout << std::format("Error: Failed to explore {} free blocks allocator ({})\n", prettify_path(path),
                                e.what());
     }
-    auto shadow_dir_1 = area->GetShadowDirectory1();
-    if (shadow_dir_1.has_value()) {
-      exploreDir(*shadow_dir_1, path / ".shadow_dir_1", true);
-    } else {
-      std::cout << std::format("Error: Failed to explore {} shadow dir 1 ({})\n", prettify_path(path),
-                               WfsException(shadow_dir_1.error()).what());
+    try {
+      exploreDir(throw_if_error(area->GetShadowDirectory1()), path / ".shadow_dir_1", true);
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to explore {} shadow dir 12 ({})\n", prettify_path(path), e.what());
     }
-    auto shadow_dir_2 = area->GetShadowDirectory1();
-    if (shadow_dir_2.has_value()) {
-      exploreDir(*shadow_dir_1, path / ".shadow_dir_1", true);
-    } else {
-      std::cout << std::format("Error: Failed to explore {} shadow dir 2 ({})\n", prettify_path(path),
-                               WfsException(shadow_dir_2.error()).what());
+    try {
+      exploreDir(throw_if_error(area->GetShadowDirectory2()), path / ".shadow_dir_2", true);
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to explore {} shadow dir 2 ({})\n", prettify_path(path), e.what());
+    }
+    try {
+      area->GetTransactionsArea1();
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to explore {} transactions area 1 ({})\n", prettify_path(path), e.what());
+    }
+    try {
+      area->GetTransactionsArea2();
+    } catch (const WfsException& e) {
+      std::cout << std::format("Error: Failed to explore {} transactions area 2 ({})\n", prettify_path(path), e.what());
     }
   }
   for (auto [name, item_or_error] : *dir) {
diff --git a/wfslib b/wfslib
index 631fe60c1a14..c67ff8d25641 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 631fe60c1a14d676b583da699198621e75ffe67f
+Subproject commit c67ff8d256413f087b15abdbd677363bc8b03864
