From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/48] nixos/services.tailscale: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:11 +0000
Message-ID: <361257.patch.382850477a22@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/382850477a226a54d9d11abaf4e1ee99477d65ca
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tailscale.nix | 85 +++++++++----------
 1 file changed, 41 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index d30193ecc129..349b970b4e96 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -1,50 +1,47 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.tailscale;
   isNetworkd = config.networking.useNetworkd;
 in {
-  meta.maintainers = with maintainers; [ mbaillie mfrw ];
+  meta.maintainers = with lib.maintainers; [ mbaillie mfrw ];
 
   options.services.tailscale = {
-    enable = mkEnableOption "Tailscale client daemon";
+    enable = lib.mkEnableOption "Tailscale client daemon";
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 41641;
       description = "The port to listen on for tunnel traffic (0=autoselect).";
     };
 
-    interfaceName = mkOption {
-      type = types.str;
+    interfaceName = lib.mkOption {
+      type = lib.types.str;
       default = "tailscale0";
       description = ''The interface name for tunnel traffic. Use "userspace-networking" (beta) to not use TUN.'';
     };
 
-    permitCertUid = mkOption {
-      type = types.nullOr types.nonEmptyStr;
+    permitCertUid = lib.mkOption {
+      type = lib.types.nullOr lib.types.nonEmptyStr;
       default = null;
       description = "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
     };
 
-    disableTaildrop = mkOption {
+    disableTaildrop = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = "Whether to disable the Taildrop feature for sending files between nodes.";
     };
 
     package = lib.mkPackageOption pkgs "tailscale" {};
 
-    openFirewall = mkOption {
+    openFirewall = lib.mkOption {
       default = false;
-      type = types.bool;
+      type = lib.types.bool;
       description = "Whether to open the firewall for the specified port.";
     };
 
-    useRoutingFeatures = mkOption {
-      type = types.enum [ "none" "client" "server" "both" ];
+    useRoutingFeatures = lib.mkOption {
+      type = lib.types.enum [ "none" "client" "server" "both" ];
       default = "none";
       example = "server";
       description = ''
@@ -57,8 +54,8 @@ in {
       '';
     };
 
-    authKeyFile = mkOption {
-      type = types.nullOr types.path;
+    authKeyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       example = "/run/secrets/tailscale_key";
       description = ''
@@ -67,21 +64,21 @@ in {
       '';
     };
 
-    authKeyParameters = mkOption {
-      type = types.submodule {
+    authKeyParameters = lib.mkOption {
+      type = lib.types.submodule {
         options = {
-          ephemeral = mkOption {
-            type = types.nullOr types.bool;
+          ephemeral = lib.mkOption {
+            type = lib.types.nullOr lib.types.bool;
             default = null;
             description = "Whether to register as an ephemeral node.";
           };
-          preauthorized = mkOption {
-            type = types.nullOr types.bool;
+          preauthorized = lib.mkOption {
+            type = lib.types.nullOr lib.types.bool;
             default = null;
             description = "Whether to skip manual device approval.";
           };
-          baseURL = mkOption {
-            type = types.nullOr types.str;
+          baseURL = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
             default = null;
             description = "Base URL for the Tailscale API.";
           };
@@ -94,31 +91,31 @@ in {
       '';
     };
 
-    extraUpFlags = mkOption {
+    extraUpFlags = lib.mkOption {
       description = ''
         Extra flags to pass to {command}`tailscale up`. Only applied if `authKeyFile` is specified.";
       '';
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       default = [];
       example = ["--ssh"];
     };
 
-    extraSetFlags = mkOption {
+    extraSetFlags = lib.mkOption {
       description = "Extra flags to pass to {command}`tailscale set`.";
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       default = [];
       example = ["--advertise-exit-node"];
     };
 
-    extraDaemonFlags = mkOption {
+    extraDaemonFlags = lib.mkOption {
       description = "Extra flags to pass to {command}`tailscaled`.";
-      type = types.listOf types.str;
+      type = lib.types.listOf lib.types.str;
       default = [];
       example = ["--no-logs-no-support"];
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ]; # for the CLI
     systemd.packages = [ cfg.package ];
     systemd.services.tailscaled = {
@@ -152,7 +149,7 @@ in {
       stopIfChanged = false;
     };
 
-    systemd.services.tailscaled-autoconnect = mkIf (cfg.authKeyFile != null) {
+    systemd.services.tailscaled-autoconnect = lib.mkIf (cfg.authKeyFile != null) {
       after = ["tailscaled.service"];
       wants = ["tailscaled.service"];
       wantedBy = [ "multi-user.target" ];
@@ -177,12 +174,12 @@ in {
         done
         status=$(${statusCommand})
         if [[ "$status" == "NeedsLogin" || "$status" == "NeedsMachineAuth" ]]; then
-          ${lib.getExe cfg.package} up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
+          ${lib.getExe cfg.package} up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${lib.escapeShellArgs cfg.extraUpFlags}
         fi
       '';
     };
 
-    systemd.services.tailscaled-set = mkIf (cfg.extraSetFlags != []) {
+    systemd.services.tailscaled-set = lib.mkIf (cfg.extraSetFlags != []) {
       after = ["tailscaled.service"];
       wants = ["tailscaled.service"];
       wantedBy = [ "multi-user.target" ];
@@ -190,22 +187,22 @@ in {
         Type = "oneshot";
       };
       script = ''
-        ${lib.getExe cfg.package} set ${escapeShellArgs cfg.extraSetFlags}
+        ${lib.getExe cfg.package} set ${lib.escapeShellArgs cfg.extraSetFlags}
       '';
     };
 
-    boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
-      "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
-      "net.ipv6.conf.all.forwarding" = mkOverride 97 true;
+    boot.kernel.sysctl = lib.mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
+      "net.ipv4.conf.all.forwarding" = lib.mkOverride 97 true;
+      "net.ipv6.conf.all.forwarding" = lib.mkOverride 97 true;
     };
 
-    networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ cfg.port ];
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
 
-    networking.firewall.checkReversePath = mkIf (cfg.useRoutingFeatures == "client" || cfg.useRoutingFeatures == "both") "loose";
+    networking.firewall.checkReversePath = lib.mkIf (cfg.useRoutingFeatures == "client" || cfg.useRoutingFeatures == "both") "loose";
 
     networking.dhcpcd.denyInterfaces = [ cfg.interfaceName ];
 
-    systemd.network.networks."50-tailscale" = mkIf isNetworkd {
+    systemd.network.networks."50-tailscale" = lib.mkIf isNetworkd {
       matchConfig = {
         Name = cfg.interfaceName;
       };
