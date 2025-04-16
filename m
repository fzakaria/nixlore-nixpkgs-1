From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/meilisearch: add dumpless upgrade option
Date: Wed, 16 Apr 2025 15:46:20 +0000
Message-ID: <399250.patch.240390342d25@nixpkgs.nixlore.dev>
In-Reply-To: <399250@nixpkgs.nixlore.dev>
References: <399250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399250/commits/240390342d251ea95a300a677a5a9b151757858f
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default is false since it is still experimental.

See #327978
---
 nixos/modules/services/search/meilisearch.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index 1a1465b8e222..03b581c4d8cd 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -108,6 +108,21 @@ in
       type = lib.types.str;
     };
 
+    # TODO: turn on by default when it stops being experimental
+    dumplessUpgrade = lib.mkOption {
+      default = false;
+      example = true;
+      description = ''
+        Whether to enable (experimental) dumpless upgrade.
+
+        Allows upgrading from Meilisearch >=v1.12 to Meilisearch >=v1.13 without manually
+        dumping and importing the database.
+
+        More information at https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade
+      '';
+      type = lib.types.bool;
+    };
+
   };
 
   ###### implementation
@@ -129,6 +144,7 @@ in
         MEILI_DUMP_DIR = "/var/lib/meilisearch/dumps";
         MEILI_LOG_LEVEL = cfg.logLevel;
         MEILI_MAX_INDEX_SIZE = cfg.maxIndexSize;
+        MEILI_EXPERIMENTAL_DUMPLESS_UPGRADE = lib.boolToString cfg.dumplessUpgrade;
       };
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/meilisearch";
