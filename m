From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] allow failure of clone
Date: Mon, 05 Aug 2024 04:07:18 +0000
Message-ID: <332392.patch.0d267e013d2c@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/0d267e013d2c1596bb224e419839e2e1ef784927
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/modules/services/openmesh/xnode/admin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 44255374e6df..2c3a34bb3a6d 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -54,7 +54,7 @@ in
 
       serviceConfig = {
         ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir}/${cfg.localStateFilename} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
-        ExecStartPre = ''(test -d ${cfg.stateDir}/xnodeos && ${lib.getExe pkgs.git} -C ${cfg.stateDir}/xnodeos pull --rebase) || ${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
+        ExecStartPre = ''-${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
