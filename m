From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/slurm: slurmdbd.service: dont mark ready until tcp connections can be accepted
Date: Thu, 16 Nov 2023 18:28:25 +0000
Message-ID: <267936.patch.ff0e0c3a61ce@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936/commits/ff0e0c3a61ceaa1dcb07cb62a9fca4c42fa34f47
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is important when ready slurmdbd and slurmctld on the same node
---
 nixos/modules/services/computing/slurm/slurm.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 049c55543893..c744150b917c 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -78,6 +78,12 @@ in
       dbdserver = {
         enable = mkEnableOption (lib.mdDoc "SlurmDBD service");
 
+        waitUntilReady = mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc "Prevent slurmdbd.service from reporting as ready until localhost:6819 is open";
+        };
+
         dbdHost = mkOption {
           type = types.str;
           default = config.networking.hostName;
@@ -449,6 +455,13 @@ in
         exec ${cfg.package}/bin/slurmdbd -D
       '';
 
+      postStart = ''
+        for i in $(seq 128) ; do
+          ${pkgs.netcat-gnu}/bin/nc -z localhost 6819 && exit 0
+        done
+        exit 1
+      '';
+
       serviceConfig = {
         RuntimeDirectory = "slurmdbd";
         Type = "simple";
