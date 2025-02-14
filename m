From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glpi-agent: fix missing directory
Date: Fri, 14 Feb 2025 00:58:06 +0000
Message-ID: <381912.patch.f9e8aafeb986@nixpkgs.nixlore.dev>
In-Reply-To: <381912@nixpkgs.nixlore.dev>
References: <381912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381912/commits/f9e8aafeb98614cb4a5297360ec03232248905ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fbe520b3a9bce08262f269241809f210565849a5)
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
