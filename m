From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/64] nixos/yarn: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:43 +0000
Message-ID: <343796.patch.67014ad328cf@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/67014ad328cf6e698a5897919b4efa0824fafb01
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/hadoop/yarn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/cluster/hadoop/yarn.nix b/nixos/modules/services/cluster/hadoop/yarn.nix
index 0a7b4b7e67b0..0ec1c962ef85 100644
--- a/nixos/modules/services/cluster/hadoop/yarn.nix
+++ b/nixos/modules/services/cluster/hadoop/yarn.nix
@@ -141,9 +141,9 @@ in
     (mkIf cfg.yarn.nodemanager.enable {
       # Needed because yarn hardcodes /bin/bash in container start scripts
       # These scripts can't be patched, they are generated at runtime
-      systemd.tmpfiles.rules = [
-        (mkIf cfg.yarn.nodemanager.addBinBash "L /bin/bash - - - - /run/current-system/sw/bin/bash")
-      ];
+      systemd.tmpfiles.settings."10-yarn" = mkIf cfg.yarn.nodemanager.addBinBash {
+        "/bin/bash".L.argument = "/run/current-system/sw/bin/bash";
+      };
 
       systemd.services.yarn-nodemanager = {
         description = "Hadoop YARN NodeManager";
