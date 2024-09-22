From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/64] nixos/uwsgi: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:12 +0000
Message-ID: <343796.patch.a22d2702f6f4@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/a22d2702f6f4aedc9dd1049fa26521ec38fb80d6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/uwsgi.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index e4e3d346f256..8c1d23bfaec5 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -187,9 +187,12 @@ in {
   };
 
   config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = optional (cfg.runDir != "/run/uwsgi") ''
-      d ${cfg.runDir} 775 ${cfg.user} ${cfg.group}
-    '';
+    systemd.tmpfiles.settings."10-uwsgi" = mkIf (cfg.runDir != "/run/uwsgi") {
+      ${cfg.runDir}.d ={
+        inherit (cfg) user group;
+        mode = "0775";
+      };
+    };
 
     systemd.services.uwsgi = {
       wantedBy = [ "multi-user.target" ];
