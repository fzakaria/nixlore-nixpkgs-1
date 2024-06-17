From: "llkaze" <linching14456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cockpit: add listenAddress and listenPort
Date: Mon, 17 Jun 2024 16:11:13 +0000
Message-ID: <320564.patch.89645d319e44@nixpkgs.nixlore.dev>
In-Reply-To: <320564@nixpkgs.nixlore.dev>
References: <320564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320564/commits/89645d319e44e24dbc8a62474570e3171859c5d0
X-GitHub-Login: lcliu-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed port option to listenPort
Added listenAddress option
---
 nixos/modules/services/monitoring/cockpit.nix | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
index 64e26ce4e127..11b086f86023 100644
--- a/nixos/modules/services/monitoring/cockpit.nix
+++ b/nixos/modules/services/monitoring/cockpit.nix
@@ -2,9 +2,12 @@
 
 let
   cfg = config.services.cockpit;
-  inherit (lib) types mkEnableOption mkOption mkIf literalMD mkPackageOption;
+  inherit (lib) types mkEnableOption mkOption mkIf literalMD mkPackageOption mkRenamedOptionModule concatStringsSep;
   settingsFormat = pkgs.formats.ini {};
 in {
+  imports = [
+    (mkRenamedOptionModule [ "services" "cockpit" "port" ] [ "services" "cockpit" "listenPort" ])
+  ];
   options = {
     services.cockpit = {
       enable = mkEnableOption "Cockpit";
@@ -13,7 +16,7 @@ in {
         default = [ "cockpit" ];
       };
 
-      settings = lib.mkOption {
+      settings = mkOption {
         type = settingsFormat.type;
 
         default = {};
@@ -25,12 +28,23 @@ in {
         '';
       };
 
-      port = mkOption {
+      listenPort = mkOption {
         description = "Port where cockpit will listen.";
         type = types.port;
         default = 9090;
       };
 
+      listenAddress = mkOption {
+        description = ''
+          Address cockpit will listen on.
+
+          After changing the listening address it might be necessary to reload related systemd units.
+        '';
+        type = types.str;
+        default = "0.0.0.0";
+        example = "127.0.0.1";
+      };
+
       openFirewall = mkOption {
         description = "Open port for cockpit.";
         type = types.bool;
@@ -51,7 +65,7 @@ in {
 
     security.pam.services.cockpit = {};
 
-    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.listenPort ];
 
     # units are in reverse sort order if you ls $out/lib/systemd/system
     # all these units are basically verbatim translated from upstream
@@ -158,7 +172,7 @@ in {
         Wants = "cockpit-motd.service";
       };
       socketConfig = {
-        ListenStream = cfg.port;
+        ListenStream = concatStringsSep ":" [ cfg.listenAddress (toString cfg.listenPort) ];
         ExecStartPost = [
           "-${cfg.package}/share/cockpit/motd/update-motd \"\" localhost"
           "-${pkgs.coreutils}/bin/ln -snf active.motd /run/cockpit/motd"
