From: "Gregor Kleen" <20089782+gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pppd: switch systemd service type to notify
Date: Tue, 12 Dec 2023 12:04:38 +0000
Message-ID: <273756.patch.59da4bfd3883@nixpkgs.nixlore.dev>
In-Reply-To: <273756@nixpkgs.nixlore.dev>
References: <273756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273756/commits/59da4bfd388357116bf933b9782fae5eb29d66c4
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pppd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index a21ff203fea0..ed41512e14df 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -96,7 +96,8 @@ in
               ];
             in
             {
-              ExecStart = "${getBin cfg.package}/sbin/pppd call ${peerCfg.name} nodetach nolog";
+              Type = "notify";
+              ExecStart = "${getBin cfg.package}/sbin/pppd call ${peerCfg.name} up_sdnotify nolog";
               Restart = "always";
               RestartSec = 5;
 
