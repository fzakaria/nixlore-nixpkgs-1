From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixos/searx: rename runInUwsgi to configureUwsgi
Date: Sun, 06 Oct 2024 02:01:16 +0000
Message-ID: <346777.patch.681b727dc61e@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/681b727dc61e85ffba475e4e6f5aeea9d1616acb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 0253375fbb86..591696f739e6 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -53,6 +53,7 @@ in
 
   imports = [
     (mkRenamedOptionModule [ "services" "searx" "configFile" ] [ "services" "searx" "settingsFile" ])
+    (mkRenamedOptionModule [ "services" "searx" "runInUwsgi" ] [ "services" "searx" "configureUwsgi" ])
   ];
 
   options = {
@@ -185,7 +186,7 @@ in
 
       package = mkPackageOption pkgs "searxng" { };
 
-      runInUwsgi = mkOption {
+      configureUwsgi = mkOption {
         type = types.bool;
         default = false;
         description = ''
@@ -250,7 +251,7 @@ in
       script = generateConfig;
     };
 
-    systemd.services.searx = mkIf (!cfg.runInUwsgi) {
+    systemd.services.searx = mkIf (!cfg.configureUwsgi) {
       description = "Searx server, the meta search engine.";
       wantedBy = [ "multi-user.target" ];
       requires = [ "searx-init.service" ];
@@ -273,7 +274,7 @@ in
       };
     };
 
-    systemd.services.uwsgi = mkIf cfg.runInUwsgi {
+    systemd.services.uwsgi = mkIf cfg.configureUwsgi {
       requires = [ "searx-init.service" ];
       after = [ "searx-init.service" ];
     };
@@ -284,7 +285,7 @@ in
       redis.url = lib.mkIf cfg.redisCreateLocally "unix://${config.services.redis.servers.searx.unixSocket}";
     };
 
-    services.uwsgi = mkIf cfg.runInUwsgi {
+    services.uwsgi = mkIf cfg.configureUwsgi {
       enable = true;
       plugins = [ "python3" ];
 
