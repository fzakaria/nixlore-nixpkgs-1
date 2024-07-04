From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/elasticsearch: refactor definition for option enable
Date: Thu, 04 Jul 2024 22:37:13 +0000
Message-ID: <324692.patch.2732f6143357@nixpkgs.nixlore.dev>
In-Reply-To: <324692@nixpkgs.nixlore.dev>
References: <324692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324692/commits/2732f6143357e043cc4b5d9bbbb450b12944b23e
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/elasticsearch.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 8f17a9f455a1..da979eedc7e2 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -56,11 +56,7 @@ in
   ###### interface
 
   options.services.elasticsearch = {
-    enable = mkOption {
-      description = "Whether to enable elasticsearch.";
-      default = false;
-      type = types.bool;
-    };
+    enable = mkEnableOption "Elasticsearch";
 
     package = mkPackageOption pkgs "elasticsearch" { };
 
