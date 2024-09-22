From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/64] nixos/gollum: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:31 +0000
Message-ID: <343796.patch.6c99e929b398@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/6c99e929b398fc831024cc23c0e8207f1c2bd003
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gollum.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index ccfa63d3823d..0f65a75b1ddd 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -132,7 +132,9 @@ in
 
     users.groups."${cfg.group}" = { };
 
-    systemd.tmpfiles.rules = [ "d '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -" ];
+    systemd.tmpfiles.settings."10-gollum".${cfg.stateDir}.d = {
+      inherit (cfg) user group;
+    };
 
     systemd.services.gollum = {
       description = "Gollum wiki";
