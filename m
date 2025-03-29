From: "hyper_ch" <gitlab.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshguard: adding options for subnet bans
Date: Sat, 29 Mar 2025 17:04:00 +0000
Message-ID: <394373.patch.306ff892ebc5@nixpkgs.nixlore.dev>
In-Reply-To: <394373@nixpkgs.nixlore.dev>
References: <394373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394373/commits/306ff892ebc5d0948c22942d3c8aca7a1bf3db36
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 49d27ad61eb6..a55d0a52b14a 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -19,10 +19,14 @@ let
         ++ (map (name: "-t ${lib.escapeShellArg name}") cfg.services)
       );
       backend = if config.networking.nftables.enable then "sshg-fw-nft-sets" else "sshg-fw-ipset";
+      ipv4_subnet = builtins.toString cfg.ipv4_subnet;
+      ipv6_subnet = builtins.toString cfg.ipv6_subnet;
     in
     pkgs.writeText "sshguard.conf" ''
       BACKEND="${pkgs.sshguard}/libexec/${backend}"
       LOGREADER="LANG=C ${config.systemd.package}/bin/journalctl ${args}"
+      IPV4_SUBNET=${ipv4_subnet}
+      IPV6_SUBNET=${ipv6_subnet}
     '';
 
 in
@@ -82,6 +86,22 @@ in
         '';
       };
 
+      ipv4_subnet = lib.mkOption {
+        default = 32;
+        type = lib.types.ints.unsigned;
+        description = ''
+          IPv4 subnet size to block. Defaults to a single address, CIDR notation.
+        '';
+      };
+
+      ipv6_subnet = lib.mkOption {
+        default = 128;
+        type = lib.types.ints.unsigned;
+        description = ''
+          IPv6 subnet size to block. Defaults to a single address, CIDR notation.
+        '';
+      };
+
       whitelist = lib.mkOption {
         default = [ ];
         example = [
