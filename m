From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fixup! nixos/adguard-exporter: init module
Date: Fri, 24 May 2024 13:44:35 +0000
Message-ID: <314291.patch.9ed275ff8378@nixpkgs.nixlore.dev>
In-Reply-To: <314291@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291/commits/9ed275ff837864c59a7ba3d3b9cb1c42c382b0b1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/adguard-exporter.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/adguard-exporter.nix b/nixos/modules/services/monitoring/adguard-exporter.nix
index 100e9e33a3cc..b3b87ae6dfa6 100644
--- a/nixos/modules/services/monitoring/adguard-exporter.nix
+++ b/nixos/modules/services/monitoring/adguard-exporter.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, utils, ... }:
 
 with lib;
 let
@@ -83,7 +83,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" "network-online.target" ];
       serviceConfig = let
-        args = lib.concatStringsSep " " ([
+        args = [
           "-interval ${cfg.interval}"
           "-adguard_protocol ${cfg.protocol}"
           "-adguard_hostname ${cfg.hostname}"
@@ -93,9 +93,11 @@ in {
           "-adguard_port ${toString cfg.port}"
           "-log_limit ${toString cfg.logLimit}"
           "-server_port ${toString cfg.exporterPort}"
-        ] ++ cfg.extraArgs);
+        ] ++ cfg.extraArgs;
       in {
-        ExecStart = "${pkgs.adguard-exporter}/bin/adguard-exporter ${args}";
+        ExecStart = ''
+          ${pkgs.adguard-exporter}/bin/adguard-exporter ${utils.escapeSystemdExecArgs args}
+        '';
         Restart = "always";
         PrivateTmp = true;
         ProtectHome = true;
