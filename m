From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/elasticsearch: rename extraConf -> extraConfig
Date: Thu, 04 Jul 2024 22:37:11 +0000
Message-ID: <324692.patch.4e4d97efb16e@nixpkgs.nixlore.dev>
In-Reply-To: <324692@nixpkgs.nixlore.dev>
References: <324692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324692/commits/4e4d97efb16e63bd0395ad82a95c42f423952a23
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extraConfig` is by far more used and in none of the official
doumentations is `extraConf` to be found.
---
 nixos/doc/manual/release-notes/rl-2411.section.md |  2 ++
 nixos/modules/services/search/elasticsearch.nix   | 11 +++++++++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index fadc14827a9f..d7bc95c6cea7 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -174,6 +174,8 @@
 
 - The `services.patroni.raft` option has been removed, as Raft has been [deprecated by upstream since 3.0.0](https://github.com/patroni/patroni/blob/master/docs/releases.rst#version-300)
 
+- The `services.elasticsearch.extraConf` option has been renamed to `extraConfig` for consistency
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index db19e47493a6..ba77bb725479 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -16,7 +16,7 @@ let
     http.port: ${toString cfg.port}
     transport.port: ${toString cfg.tcp_port}
 
-    ${cfg.extraConf}
+    ${cfg.extraConfig}
   '';
 
   configDir = cfg.dataDir + "/config";
@@ -41,6 +41,13 @@ let
 in
 {
 
+  imports = [
+    (mkRenamedOptionModule
+      [ "services" "elasticsearch" "extraConf" ]
+      [ "services" "elasticsearch" "extraConfig" ]
+    )
+  ];
+
   ###### interface
 
   options.services.elasticsearch = {
@@ -82,7 +89,7 @@ in
       type = types.bool;
     };
 
-    extraConf = mkOption {
+    extraConfig = mkOption {
       description = "Extra configuration for elasticsearch.";
       default = "";
       type = types.str;
