From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glpi-agent: fix missing directory
Date: Wed, 12 Feb 2025 14:30:40 +0000
Message-ID: <381476.patch.fbe520b3a9bc@nixpkgs.nixlore.dev>
In-Reply-To: <381476@nixpkgs.nixlore.dev>
References: <381476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381476/commits/fbe520b3a9bce08262f269241809f210565849a5
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/glpi-agent.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
index 8ee18b5599bf..78c4d85a16e5 100644
--- a/nixos/modules/services/monitoring/glpi-agent.nix
+++ b/nixos/modules/services/monitoring/glpi-agent.nix
@@ -77,6 +77,16 @@ in
       }
     ];
 
+    systemd.tmpfiles.settings."10-glpi-agent" = {
+      ${cfg.stateDir} = {
+        d = {
+          mode = "0755";
+          user = "root";
+          group = "root";
+        };
+      };
+    };
+
     systemd.services.glpi-agent = {
       description = "GLPI Agent";
       wantedBy = [ "multi-user.target" ];
