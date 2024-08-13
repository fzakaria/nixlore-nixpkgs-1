From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Idempotent git pull/clone for xnodeos repository.
Date: Tue, 13 Aug 2024 06:40:17 +0000
Message-ID: <334319.patch.7581cce6dfb6@nixpkgs.nixlore.dev>
In-Reply-To: <334319@nixpkgs.nixlore.dev>
References: <334319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334319/commits/7581cce6dfb609a978e4821ad77d02e6100a5bd2
X-GitHub-Login: dowdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/modules/services/openmesh/xnode/admin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index bb109a563382..44255374e6df 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -54,7 +54,7 @@ in
 
       serviceConfig = {
         ExecStart = ''${lib.getExe cfg.package} -p ${cfg.stateDir}/${cfg.localStateFilename} ${cfg.remoteDir} ${toString cfg.searchInterval}''; 
-        ExecStartPre = ''${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
+        ExecStartPre = ''(test -d ${cfg.stateDir}/xnodeos && ${lib.getExe pkgs.git} -C ${cfg.stateDir}/xnodeos pull --rebase) || ${lib.getExe pkgs.git} clone --branch feature/import-agent-config-dynamically https://github.com/openmesh-network/xnodeos ${cfg.stateDir}/xnodeos'';
         Restart = "always";
         WorkingDirectory = cfg.stateDir;
         StateDirectory = "openmesh-xnode-admin";
