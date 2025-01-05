From: "Chlorodose" <chlorodose@chlorodose.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pppd: add systemd notify support
Date: Sun, 05 Jan 2025 01:12:51 +0000
Message-ID: <371022.patch.6e85c9131d70@nixpkgs.nixlore.dev>
In-Reply-To: <371022@nixpkgs.nixlore.dev>
References: <371022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371022/commits/6e85c9131d70764e2827c45374765a1d0b8d156d
X-GitHub-Login: lilith-aster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pppd.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index b4ea3e213f88..caf251c82029 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -96,7 +96,8 @@ in
               ];
             in
             {
-              ExecStart = "${getBin cfg.package}/sbin/pppd call ${peerCfg.name} nodetach nolog";
+              Type = "notify";
+              ExecStart = "${getBin cfg.package}/sbin/pppd call ${peerCfg.name} nodetach nolog up_sdnotify";
               Restart = "always";
               RestartSec = 5;
 
@@ -145,7 +146,7 @@ in
               RuntimeDirectory = "pppd";
               RuntimeDirectoryPreserve = true;
             };
-          wantedBy = mkIf peerCfg.autostart [ "multi-user.target" ];
+          wantedBy = mkIf peerCfg.autostart [ "network.target" ];
         };
       };
 
