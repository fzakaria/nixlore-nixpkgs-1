From: "HE7086" <me@heyi7086.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-wireguard-exporter: add support for new flags
Date: Tue, 01 Jul 2025 10:18:41 +0000
Message-ID: <421455.patch.e20c1021e30e@nixpkgs.nixlore.dev>
In-Reply-To: <421455@nixpkgs.nixlore.dev>
References: <421455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421455/commits/e20c1021e30e3606664f0c22fbfd97cb2a5495ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab2dc5c3f959b945b7d8dff5b59f69b58e06c18d)
---
 .../prometheus/exporters/wireguard.nix        | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix b/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
index f091aac2347d..518e5d35ece5 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
@@ -15,16 +15,18 @@ let
     mkEnableOption
     optionalString
     escapeShellArg
+    concatStringsSep
+    concatMapStringsSep
     ;
 in
 {
   port = 9586;
   imports = [
     (mkRenamedOptionModule [ "addr" ] [ "listenAddress" ])
-    ({
+    {
       options.warnings = options.warnings;
       options.assertions = options.assertions;
-    })
+    }
   ];
   extraOpts = {
     verbose = mkEnableOption "verbose logging mode for prometheus-wireguard-exporter";
@@ -44,6 +46,15 @@ in
       '';
     };
 
+    interfaces = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Specifies the interface(s) passed to the wg show <interface> dump parameter.
+        By default all interfaces are used.
+      '';
+    };
+
     singleSubnetPerField = mkOption {
       type = types.bool;
       default = false;
@@ -70,6 +81,14 @@ in
         Adds the `wireguard_latest_handshake_delay_seconds` metric that automatically calculates the seconds passed since the last handshake.
       '';
     };
+
+    prependSudo = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether or no to prepend sudo to wg commands.
+      '';
+    };
   };
   serviceOpts = {
     path = [ pkgs.wireguard-tools ];
@@ -85,7 +104,10 @@ in
           ${optionalString cfg.singleSubnetPerField "-s true"} \
           ${optionalString cfg.withRemoteIp "-r true"} \
           ${optionalString cfg.latestHandshakeDelay "-d true"} \
-          ${optionalString (cfg.wireguardConfig != null) "-n ${escapeShellArg cfg.wireguardConfig}"}
+          ${optionalString cfg.prependSudo "-a true"} \
+          ${optionalString (cfg.wireguardConfig != null) "-n ${escapeShellArg cfg.wireguardConfig}"} \
+          ${concatMapStringsSep " " (i: "-i ${i}") cfg.interfaces} \
+          ${concatStringsSep " " cfg.extraFlags}
       '';
       RestrictAddressFamilies = [
         # Need AF_NETLINK to collect data
