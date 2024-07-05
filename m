From: "Martin Messer" <martin.messer@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pkgs.elasticsearch: add elasticsearch7Plugins in preparation for elasticsearch 8
Date: Fri, 05 Jul 2024 11:14:33 +0000
Message-ID: <324787.patch.360238cf8e90@nixpkgs.nixlore.dev>
In-Reply-To: <324787@nixpkgs.nixlore.dev>
References: <324787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324787/commits/360238cf8e907276dea4675fd694a0f2e8a28629
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d45b7308de6..c520e45cdac5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7660,10 +7660,12 @@ with pkgs;
   };
   elasticsearch = elasticsearch7;
 
-  elasticsearchPlugins = recurseIntoAttrs (
-    callPackage ../servers/search/elasticsearch/plugins.nix {}
+  elasticsearch7Plugins = recurseIntoAttrs (
+    callPackage ../servers/search/elasticsearch/plugins.nix { elasticsearch = elasticsearch7; }
   );
 
+  elasticsearchPlugins = elasticsearch7Plugins;
+
   embree = callPackage ../development/libraries/embree { };
   embree2 = callPackage ../development/libraries/embree/2.x.nix { };
 
