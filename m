From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/64] nixos/collectd: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:20 +0000
Message-ID: <343796.patch.bafb26a339ed@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/bafb26a339ed56ba9a613311b53fcee50e12614b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/collectd.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
index fe9b1214e5c1..55bb04ed166c 100644
--- a/nixos/modules/services/monitoring/collectd.nix
+++ b/nixos/modules/services/monitoring/collectd.nix
@@ -128,9 +128,7 @@ in {
       '') cfg.include}
     '';
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - ${cfg.user} - - -"
-    ];
+    systemd.tmpfiles.settings."10-collectd".${cfg.dataDir}.d.user = cfg.user;
 
     systemd.services.collectd = {
       description = "Collectd Monitoring Agent";
