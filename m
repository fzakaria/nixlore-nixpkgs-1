From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mealie: Store the mealie data dir in a variable
Date: Tue, 07 May 2024 23:15:59 +0000
Message-ID: <309969.patch.7a49c589f2bc@nixpkgs.nixlore.dev>
In-Reply-To: <309969@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969/commits/7a49c589f2bc2d78bf35984088d9f5a68e939d63
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such that we don't forget to update only some instances of it in the
future.
---
 nixos/modules/services/web-apps/mealie.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
index 75e2b9ab0e86..fd2db0158ff6 100644
--- a/nixos/modules/services/web-apps/mealie.nix
+++ b/nixos/modules/services/web-apps/mealie.nix
@@ -2,6 +2,9 @@
 let
   cfg = config.services.mealie;
   pkg = cfg.package;
+
+  # The directory where mealie user data is stored.
+  mealieDataDir = "/var/lib/mealie";
 in
 {
   options.services.mealie = {
@@ -112,8 +115,8 @@ in
         ALEMBIC_CONFIG_FILE = "${pkg}/config/alembic.ini";
         API_PORT = toString cfg.port;
         BASE_URL = "http://localhost:${cfg.port}";
-        DATA_DIR = "/var/lib/mealie";
-        CRF_MODEL_PATH = "/var/lib/mealie/model.crfmodel";
+        DATA_DIR = mealieDataDir;
+        CRF_MODEL_PATH = "${mealieDataDir}/model.crfmodel";
       } // (builtins.mapAttrs (_: val: toString val) cfg.settings);
 
       serviceConfig = {
@@ -131,7 +134,7 @@ in
         #
         # Also, unset the state directory, as mealie won't be writing to it when
         # a custom data directory is in use.
-        // lib.mkIf (environment.DATA_DIR != "/var/lib/mealie") {
+        // lib.mkIf (environment.DATA_DIR != mealieDataDir) {
           ReadWritePaths = [ environment.DATA_DIR ];
           StateDirectory = null;
         };
