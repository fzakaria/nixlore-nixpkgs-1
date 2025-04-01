From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/72] fix transactions area reencrypting
Date: Tue, 01 Apr 2025 12:37:03 +0000
Message-ID: <395161.patch.ef64c2e05fde@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/ef64c2e05fdec33381ba3762226e7b2918d83b48
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-reencryptor/src/main.cpp | 4 ++--
 wfslib                       | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 23d1ac1cd841..c2ee0de99cb0 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -102,12 +102,12 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
       std::cout << std::format("Error: Failed to explore {} shadow dir 2 ({})\n", prettify_path(path), e.what());
     }
     try {
-      area->GetTransactionsArea1();
+      throw_if_error(area->GetTransactionsArea1());
     } catch (const WfsException& e) {
       std::cout << std::format("Error: Failed to explore {} transactions area 1 ({})\n", prettify_path(path), e.what());
     }
     try {
-      area->GetTransactionsArea2();
+      throw_if_error(area->GetTransactionsArea2());
     } catch (const WfsException& e) {
       std::cout << std::format("Error: Failed to explore {} transactions area 2 ({})\n", prettify_path(path), e.what());
     }
diff --git a/wfslib b/wfslib
index 54d8fc9dd8e1..50bf97effc0a 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 54d8fc9dd8e15fba520c3dffbdb8021fb8718d65
+Subproject commit 50bf97effc0a1ffb963fe4d71b3bb781bd432454
