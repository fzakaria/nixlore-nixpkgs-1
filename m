From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/dae: fix file location resolve
Date: Fri, 03 Nov 2023 16:45:07 +0000
Message-ID: <265270.patch.3df95e04f16b@nixpkgs.nixlore.dev>
In-Reply-To: <265270@nixpkgs.nixlore.dev>
References: <265270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265270/commits/3df95e04f16b335945ce57f3dd029b4f16f2baf3
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dae.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index cf3fead19be5..7006dc7774e5 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -97,11 +97,15 @@ in
   };
 
   config = lib.mkIf cfg.enable
-
     {
       environment.systemPackages = [ cfg.package ];
       systemd.packages = [ cfg.package ];
 
+      environment.etc."dae/config.dae" = {
+        mode = "0400";
+        source = pkgs.writeText "config.dae" cfg.config;
+      };
+
       networking = lib.mkIf cfg.openFirewall.enable {
         firewall =
           let portToOpen = cfg.openFirewall.port;
@@ -116,10 +120,6 @@ in
         let
           daeBin = lib.getExe cfg.package;
 
-          configPath =
-            if cfg.configFile != null
-            then cfg.configFile else pkgs.writeText "config.dae" cfg.config;
-
           TxChecksumIpGenericWorkaround = with lib;
             (getExe pkgs.writeShellApplication {
               name = "disable-tx-checksum-ip-generic";
@@ -128,14 +128,16 @@ in
                 ${lib.getExe ethtool} -K "$iface" tx-checksum-ip-generic off
               '';
             });
+
+          configPath = if cfg.configFile != null then cfg.configFile else "/etc/dae/config.dae";
         in
         {
           wantedBy = [ "multi-user.target" ];
+          
           serviceConfig = {
-            LoadCredential = [ "config.dae:${configPath}" ];
-            ExecStartPre = [ "" "${daeBin} validate -c \${CREDENTIALS_DIRECTORY}/config.dae" ]
+            ExecStartPre = [ "" "${daeBin} validate -c ${configPath}" ]
               ++ (with lib; optional cfg.disableTxChecksumIpGeneric TxChecksumIpGenericWorkaround);
-            ExecStart = [ "" "${daeBin} run --disable-timestamp -c \${CREDENTIALS_DIRECTORY}/config.dae" ];
+            ExecStart = [ "" "${daeBin} run --disable-timestamp -c ${configPath}" ];
             Environment = "DAE_LOCATION_ASSET=${cfg.assetsPath}";
           };
         };
@@ -167,4 +169,5 @@ in
         }
       ];
     };
+
 }
