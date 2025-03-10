From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/movim: improve systemd dependency directives
Date: Mon, 10 Mar 2025 17:00:07 +0000
Message-ID: <388750.patch.02600c4ac551@nixpkgs.nixlore.dev>
In-Reply-To: <388750@nixpkgs.nixlore.dev>
References: <388750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388750/commits/02600c4ac5510daac0166e8304502edd587fdd8b
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 29 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index ded4e30b5bfb..081689f8812e 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -734,8 +734,9 @@ in
         wantedBy = [ "multi-user.target" ];
         requiredBy = [ "${phpExecutionUnit}.service" ];
         before = [ "${phpExecutionUnit}.service" ];
-        after = lib.optional cfg.database.createLocally dbService;
+        wants = [ "local-fs.target" ];
         requires = lib.optional cfg.database.createLocally dbService;
+        after = lib.optional cfg.database.createLocally dbService;
 
         serviceConfig =
           {
@@ -788,8 +789,24 @@ in
       services.movim = {
         description = "Movim daemon";
         wantedBy = [ "multi-user.target" ];
-        after = [ "movim-data-setup.service" ];
-        requires = [ "movim-data-setup.service" ] ++ lib.optional cfg.database.createLocally dbService;
+        wants = [
+          "network.target"
+          "local-fs.target"
+        ];
+        requires =
+          [
+            "movim-data-setup.service"
+            "${phpExecutionUnit}.service"
+          ]
+          ++ lib.optional cfg.database.createLocally dbService
+          ++ lib.optional (cfg.nginx != null) "nginx.service";
+        after =
+          [
+            "movim-data-setup.service"
+            "${phpExecutionUnit}.service"
+          ]
+          ++ lib.optional cfg.database.createLocally dbService
+          ++ lib.optional (cfg.nginx != null) "nginx.service";
         environment = {
           PUBLIC_URL = "//${cfg.domain}";
           WS_PORT = builtins.toString cfg.port;
@@ -804,8 +821,12 @@ in
       };
 
       services.${phpExecutionUnit} = {
-        after = [ "movim-data-setup.service" ];
+        wantedBy = lib.optional (cfg.nginx != null) "nginx.service";
+        requiredBy = [ "movim.service" ];
+        before = [ "movim.service" ] ++ lib.optional (cfg.nginx != null) "nginx.service";
+        wants = [ "network.target" ];
         requires = [ "movim-data-setup.service" ] ++ lib.optional cfg.database.createLocally dbService;
+        after = [ "movim-data-setup.service" ] ++ lib.optional cfg.database.createLocally dbService;
       };
 
       tmpfiles.settings."10-movim" = with cfg; {
