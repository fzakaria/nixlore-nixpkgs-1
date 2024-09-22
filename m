From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/64] nixos/rutorrent: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:21 +0000
Message-ID: <343796.patch.8d4e84a1dee0@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/8d4e84a1dee0e466bd139b7ec44cb5fb42882e12
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index cce701fef497..b670cb836a3f 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -224,7 +224,10 @@ in {
           };
         };
 
-        tmpfiles.rules = [ "d '${cfg.dataDir}' 0775 ${cfg.user} ${cfg.group} -" ];
+        tmpfiles.settings."10-rutorrent".${cfg.dataDir}.d = {
+          inherit (cfg) user group;
+          mode = "0775";
+        };
       };
 
       users.groups."${cfg.group}" = {};
