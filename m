From: "Will Owens" <ghthor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tabby: remove scheduler systemd service
Date: Thu, 12 Dec 2024 13:01:40 +0000
Message-ID: <364586.patch.68d4a7df4998@nixpkgs.nixlore.dev>
In-Reply-To: <364586@nixpkgs.nixlore.dev>
References: <364586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364586/commits/68d4a7df4998cc112d32f38c74bb6004070ee075
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now configurable by the web GUI and that is preferred.
---
 nixos/modules/services/misc/tabby.nix | 69 +++------------------------
 1 file changed, 7 insertions(+), 62 deletions(-)

diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index 53cd553e649f..22f8ad600ce0 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  inherit (lib) types;
+  inherit (lib) types mkRemovedOptionModule;
 
   cfg = config.services.tabby;
   format = pkgs.formats.toml { };
@@ -14,6 +14,12 @@ let
   };
 in
 {
+  imports = [
+    (mkRemovedOptionModule [
+      "settings"
+      "indexInterval"
+    ] "These options are now managed within the tabby WebGUI")
+  ];
   options = {
     services.tabby = {
       enable = lib.mkEnableOption "Self-hosted AI coding assistant using large language models";
@@ -92,29 +98,6 @@ in
         '';
       };
 
-      settings = lib.mkOption {
-        inherit (format) type;
-        default = { };
-        description = ''
-          Tabby scheduler configuration
-
-          See for more details:
-          > https://tabby.tabbyml.com/docs/configuration/#repository-context-for-code-completion
-        '';
-        example = lib.literalExpression ''
-          settings = {
-            repositories = [
-              { name = "tabby"; git_url = "https://github.com/TabbyML/tabby.git"; }
-              { name = "CTranslate2"; git_url = "git@github.com:OpenNMT/CTranslate2.git"; }
-
-              # local directory is also supported, but limited by systemd DynamicUser=1
-              # adding local repositories will need to be done manually
-              { name = "repository_a"; git_url = "file:///var/lib/tabby/repository_a"; }
-            ];
-          };
-        '';
-      };
-
       usageCollection = lib.mkOption {
         type = types.bool;
         default = false;
@@ -125,22 +108,6 @@ in
           > https://tabby.tabbyml.com/docs/configuration#usage-collection
         '';
       };
-
-      indexInterval = lib.mkOption {
-        type = types.str;
-        default = "5hours";
-        example = "5hours";
-        description = ''
-          Run tabby scheduler to generate the index database at this interval.
-          Updates by default every 5 hours. This value applies to
-          `OnUnitInactiveSec`
-
-          The format is described in
-          {manpage}`systemd.time(7)`.
-
-          To disable running `tabby scheduler --now` updates, set to `"never"`
-        '';
-      };
     };
   };
 
@@ -148,7 +115,6 @@ in
 
   config = lib.mkIf cfg.enable {
     environment = {
-      etc."tabby/config.toml".source = format.generate "config.toml" cfg.settings;
       systemPackages = [ tabbyPackage ];
     };
 
@@ -185,27 +151,6 @@ in
             }
           ];
         };
-
-        services.tabby-scheduler = lib.mkIf (cfg.indexInterval != "never") {
-          wantedBy = [ "multi-user.target" ];
-          description = "Tabby repository indexing service";
-          after = [ "network.target" ];
-          environment = serviceEnv;
-          preStart = "cp -f /etc/tabby/config.toml \${TABBY_ROOT}/config.toml";
-          serviceConfig = lib.mkMerge [
-            serviceUser
-            {
-              # Type = "oneshot";
-              ExecStart = "${lib.getExe tabbyPackage} scheduler --now";
-            }
-          ];
-        };
-        timers.tabby-scheduler = lib.mkIf (cfg.indexInterval != "never") {
-          description = "Update timer for tabby-scheduler";
-          partOf = [ "tabby-scheduler.service" ];
-          wantedBy = [ "timers.target" ];
-          timerConfig.OnUnitInactiveSec = cfg.indexInterval;
-        };
       };
   };
 
