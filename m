From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/mastodon: remove some unnecessary systemd dependencies
Date: Mon, 10 Mar 2025 13:57:18 +0000
Message-ID: <388690.patch.0149780f3b72@nixpkgs.nixlore.dev>
In-Reply-To: <388690@nixpkgs.nixlore.dev>
References: <388690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388690/commits/0149780f3b72ab4c888e9f823554ca116edb6fcf
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 34ff99540d3a..7db27401d5e0 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -128,8 +128,8 @@ let
       jobClassLabel = toString ([""] ++ processCfg.jobClasses);
       threads = toString (if processCfg.threads == null then cfg.sidekiqThreads else processCfg.threads);
     in {
-      after = [ "network.target" "mastodon-init-dirs.service" ] ++ commonServices;
-      requires = [ "mastodon-init-dirs.service" ] ++ commonServices;
+      after = [ "network.target" "mastodon-init-dirs.service" ];
+      requires = [ "mastodon-init-dirs.service" ];
       description = "Mastodon sidekiq${jobClassLabel}";
       wantedBy = [ "mastodon.target" ];
       environment = env // {
@@ -154,9 +154,9 @@ let
       (map (i: {
         name = "mastodon-streaming-${toString i}";
         value = {
-          after = [ "network.target" "mastodon-init-dirs.service" ] ++ commonServices;
-          requires = [ "mastodon-init-dirs.service" ] ++ commonServices;
-          wantedBy = [ "mastodon.target" "mastodon-streaming.target" ];
+          after = [ "network.target" "mastodon-init-dirs.service" ];
+          requires = [ "mastodon-init-dirs.service" ];
+          wantedBy = [ "mastodon-streaming.target" ];
           description = "Mastodon streaming ${toString i}";
           environment = env // { SOCKET = "/run/mastodon-streaming/streaming-${toString i}.socket"; };
           serviceConfig = {
@@ -746,13 +746,11 @@ in {
     systemd.targets.mastodon = {
       description = "Target for all Mastodon services";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
     };
 
     systemd.targets.mastodon-streaming = {
       description = "Target for all Mastodon streaming services";
-      wantedBy = [ "multi-user.target" "mastodon.target" ];
-      after = [ "network.target" ];
+      wantedBy = [ "mastodon.target" ];
     };
 
     systemd.services.mastodon-init-dirs = {
@@ -815,8 +813,6 @@ in {
         # System Call Filtering
         SystemCallFilter = [ ("~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ])) "@chown" "pipe" "pipe2" ];
       } // cfgService;
-
-      after = [ "network.target" ];
     };
 
     systemd.services.mastodon-init-db = lib.mkIf cfg.automaticMigrations {
