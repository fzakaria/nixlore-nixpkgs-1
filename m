From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/56] nixos/services.elasticsearch-curator: remove `with lib;`
Date: Tue, 27 Aug 2024 19:59:08 +0000
Message-ID: <337780.patch.064afbec839c@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/064afbec839cc3d186281eda1a92cf42f93678ed
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/search/elasticsearch-curator.nix | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/search/elasticsearch-curator.nix b/nixos/modules/services/search/elasticsearch-curator.nix
index 38d33ee82bbb..a34b1821a408 100644
--- a/nixos/modules/services/search/elasticsearch-curator.nix
+++ b/nixos/modules/services/search/elasticsearch-curator.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.elasticsearch-curator;
   curatorConfig = pkgs.writeTextFile {
@@ -43,25 +40,25 @@ in
 
   options.services.elasticsearch-curator = {
 
-    enable = mkEnableOption "elasticsearch curator";
-    interval = mkOption {
+    enable = lib.mkEnableOption "elasticsearch curator";
+    interval = lib.mkOption {
       description = "The frequency to run curator, a systemd.time such as 'hourly'";
       default = "hourly";
-      type = types.str;
+      type = lib.types.str;
     };
-    hosts = mkOption {
+    hosts = lib.mkOption {
       description = "a list of elasticsearch hosts to connect to";
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       default = [ "localhost" ];
     };
-    port = mkOption {
+    port = lib.mkOption {
       description = "the port that elasticsearch is listening on";
-      type = types.port;
+      type = lib.types.port;
       default = 9200;
     };
-    actionYAML = mkOption {
+    actionYAML = lib.mkOption {
       description = "curator action.yaml file contents, alternatively use curator-cli which takes a simple action command";
-      type = types.lines;
+      type = lib.types.lines;
       example = ''
         ---
         actions:
@@ -88,7 +85,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.elasticsearch-curator = {
       startAt = cfg.interval;
       serviceConfig = {
