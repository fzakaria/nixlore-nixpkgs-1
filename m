From: "Jeevan Shikaram" <jshikaram@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-wireguard-exporter: Add a new option to export `wireguard_latest_handshake_delay_seconds`.
Date: Mon, 30 Jun 2025 10:26:00 +0000
Message-ID: <421205.patch.13877297e798@nixpkgs.nixlore.dev>
In-Reply-To: <421205@nixpkgs.nixlore.dev>
References: <421205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421205/commits/13877297e798017678bf60d00b583dc0c7aa51fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b10dabd00922911f39909b935504754407533987)
---
 .../monitoring/prometheus/exporters/wireguard.nix        | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix b/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
index 4c9269f34cfd..f091aac2347d 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/wireguard.nix
@@ -62,6 +62,14 @@ in
         Whether or not the remote IP of a WireGuard peer should be exposed via prometheus.
       '';
     };
+
+    latestHandshakeDelay = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Adds the `wireguard_latest_handshake_delay_seconds` metric that automatically calculates the seconds passed since the last handshake.
+      '';
+    };
   };
   serviceOpts = {
     path = [ pkgs.wireguard-tools ];
@@ -76,6 +84,7 @@ in
           ${optionalString cfg.verbose "-v true"} \
           ${optionalString cfg.singleSubnetPerField "-s true"} \
           ${optionalString cfg.withRemoteIp "-r true"} \
+          ${optionalString cfg.latestHandshakeDelay "-d true"} \
           ${optionalString (cfg.wireguardConfig != null) "-n ${escapeShellArg cfg.wireguardConfig}"}
       '';
       RestrictAddressFamilies = [
