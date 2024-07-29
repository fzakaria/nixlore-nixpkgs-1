From: "jervw" <jervw@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redlib: add settings and defaults option to module
Date: Mon, 29 Jul 2024 04:01:14 +0000
Message-ID: <330765.patch.3e2de66a34eb@nixpkgs.nixlore.dev>
In-Reply-To: <330765@nixpkgs.nixlore.dev>
References: <330765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330765/commits/3e2de66a34eb5fa04fb1349f4d24870bfc8cf998
X-GitHub-Login: jervw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redlib.nix | 279 ++++++++++++++++++++-----
 1 file changed, 231 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
index 0da85df46bf7..6601552b2265 100644
--- a/nixos/modules/services/misc/redlib.nix
+++ b/nixos/modules/services/misc/redlib.nix
@@ -1,30 +1,41 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+with lib; let
   cfg = config.services.redlib;
 
-  args = concatStringsSep " " ([
+  args = concatStringsSep " " [
     "--port ${toString cfg.port}"
     "--address ${cfg.address}"
-  ]);
-in
-{
+  ];
+
+  environment = concatStringsSep " " (
+    (mapAttrsToList (k: v: "LIBREDDIT_${toUpper k}=\"${v}\"") cfg.settings)
+    ++ (mapAttrsToList (k: v: "LIBREDDIT_DEFAULT_${toUpper k}=\"${v}\"") cfg.defaults)
+  );
+
+  boolToFormat = b:
+    if b
+    then "on"
+    else "off";
+in {
   imports = [
-    (mkRenamedOptionModule [ "services" "libreddit" ] [ "services" "redlib" ])
+    (mkRenamedOptionModule ["services" "libreddit"] ["services" "redlib"])
   ];
 
   options = {
     services.redlib = {
       enable = mkEnableOption "Private front-end for Reddit";
 
-      package = mkPackageOption pkgs "redlib" { };
+      package = mkPackageOption pkgs "redlib" {};
 
       address = mkOption {
         default = "0.0.0.0";
         example = "127.0.0.1";
-        type =  types.str;
+        type = types.str;
         description = "The address to listen on";
       };
 
@@ -41,50 +52,222 @@ in
         description = "Open ports in the firewall for the redlib web interface";
       };
 
+      settings = {
+        sfw_only = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enables SFW-only mode for the instance, i.e. all NSFW content is filtered.";
+          apply = boolToFormat;
+        };
+        banner = mkOption {
+          type = types.str;
+          default = "";
+          description = "Allows the server to set a banner to be displayed. Currently this is displayed on the instance info page.";
+        };
+        robots_disable_indexing = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Disables indexing of the instance by search engines.";
+          apply = boolToFormat;
+        };
+        pushshift_frontend = mkOption {
+          type = types.str;
+          default = "undelete.pullpush.io";
+          example = "www.reveddit.com";
+          description = ''Allows the server to set the Pushshift frontend to be used with "removed" links.'';
+        };
+      };
+      defaults = {
+        theme = mkOption {
+          type = types.enum [
+            "system"
+            "light"
+            "dark"
+            "black"
+            "dracula"
+            "nord"
+            "laserwave"
+            "violet"
+            "gold"
+            "rosebox"
+            "gruvboxdark"
+            "gruvboxlight"
+            "tokyoNight"
+            "icebergDark"
+          ];
+          default = "system";
+          example = "nord";
+          description = "Default site theme";
+        };
+        front_page = mkOption {
+          type = types.enum [
+            "default"
+            "popular"
+            "all"
+          ];
+          default = "default";
+          example = "popular";
+          description = "Default front page";
+        };
+        layout = mkOption {
+          type = types.enum [
+            "card"
+            "clean"
+            "compact"
+          ];
+          default = "card";
+          example = "clean";
+          description = "Default page layout";
+        };
+        wide = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enable wide UI by default";
+          apply = boolToFormat;
+        };
+        post_sort = mkOption {
+          type = types.enum [
+            "hot"
+            "new"
+            "top"
+            "rising"
+            "controversial"
+          ];
+          default = "hot";
+          example = "new";
+          description = "Default subreddit post sort";
+        };
+        comment_sort = mkOption {
+          type = types.enum [
+            "confidence"
+            "top"
+            "new"
+            "controversial"
+            "old"
+          ];
+          default = "confidence";
+          example = "controversial";
+          description = "Default comment sort";
+        };
+        blur_spoiler = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Blur spoiler previews by default";
+          apply = boolToFormat;
+        };
+        show_nsfw = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Show NSFW posts by default";
+          apply = boolToFormat;
+        };
+        blur_nsfw = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Blur NSFW previews by default";
+          apply = boolToFormat;
+        };
+        use_hls = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Use HLS for videos by default";
+          apply = boolToFormat;
+        };
+        hide_hls_notification = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Hide notification about possible HLS usage by default";
+          apply = boolToFormat;
+        };
+        autoplay_videos = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Autoplay videos by default";
+          apply = boolToFormat;
+        };
+        subscriptions = mkOption {
+          type = with types; listOf str;
+          default = [];
+          example = [
+            "oddlysatisfying"
+            "AskReddit"
+          ];
+          description = "Subreddits to subcribe to by default";
+          apply = subs: concatStringsSep "+" subs;
+        };
+        hide_awards = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Hide awards by default";
+          apply = boolToFormat;
+        };
+        hide_sidebar_summary = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Hide the summary and sidebar by default";
+          apply = boolToFormat;
+        };
+        hide_score = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Hide score by default";
+          apply = boolToFormat;
+        };
+        disable_visit_reddit_confirmation = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Do not confirm before visiting content on Reddit by default";
+          apply = boolToFormat;
+        };
+      };
     };
   };
 
   config = mkIf cfg.enable {
     systemd.services.redlib = {
-        description = "Private front-end for Reddit";
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-        serviceConfig = {
-          DynamicUser = true;
-          ExecStart = "${lib.getExe cfg.package} ${args}";
-          AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
-          Restart = "on-failure";
-          RestartSec = "2s";
-          # Hardening
-          CapabilityBoundingSet = if (cfg.port < 1024) then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
-          DeviceAllow = [ "" ];
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          PrivateDevices = true;
-          # A private user cannot have process capabilities on the host's user
-          # namespace and thus CAP_NET_BIND_SERVICE has no effect.
-          PrivateUsers = (cfg.port >= 1024);
-          ProcSubset = "pid";
-          ProtectClock = true;
-          ProtectControlGroups = true;
-          ProtectHome = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectProc = "invisible";
-          RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          SystemCallArchitectures = "native";
-          SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
-          UMask = "0077";
-        };
+      description = "Private front-end for Reddit";
+      wantedBy = ["multi-user.target"];
+      after = ["network.target"];
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = "${lib.getExe cfg.package} ${args}";
+        Environment = "${environment}";
+        AmbientCapabilities = lib.mkIf (cfg.port < 1024) ["CAP_NET_BIND_SERVICE"];
+        Restart = "on-failure";
+        RestartSec = "2s";
+        # Hardening
+        CapabilityBoundingSet =
+          if (cfg.port < 1024)
+          then ["CAP_NET_BIND_SERVICE"]
+          else [""];
+        DeviceAllow = [""];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        # A private user cannot have process capabilities on the host's user
+        # namespace and thus CAP_NET_BIND_SERVICE has no effect.
+        PrivateUsers = cfg.port >= 1024;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = ["AF_INET" "AF_INET6"];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = ["@system-service" "~@privileged" "~@resources"];
+        UMask = "0077";
+      };
     };
 
     networking.firewall = mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.port ];
+      allowedTCPPorts = [cfg.port];
     };
   };
 }
