From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/64] nixos/teamspeak3: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:18 +0000
Message-ID: <343796.patch.f265171c1f8b@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/f265171c1f8b935af6a8cd0ef0f3db26c4480b6a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/teamspeak3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/teamspeak3.nix b/nixos/modules/services/networking/teamspeak3.nix
index 17a0021ae111..90573dd3d896 100644
--- a/nixos/modules/services/networking/teamspeak3.nix
+++ b/nixos/modules/services/networking/teamspeak3.nix
@@ -139,9 +139,9 @@ in
       gid = config.ids.gids.teamspeak;
     };
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.logPath}' - ${user} ${group} - -"
-    ];
+    systemd.tmpfiles.settings."10-teamspeak3".${cfg.logPath}.d = {
+      inherit user group;
+    };
 
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.fileTransferPort ] ++ (map (port:
