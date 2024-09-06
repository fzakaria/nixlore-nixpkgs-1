From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/matrix-synapse: init postgresql database and user for local instance
Date: Fri, 06 Sep 2024 04:25:18 +0000
Message-ID: <339977.patch.2f354f3ff0d4@nixpkgs.nixlore.dev>
In-Reply-To: <339977@nixpkgs.nixlore.dev>
References: <339977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339977/commits/2f354f3ff0d4d49d389f4b8c2cc499f0925279cb
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/synapse.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 6d2e6201d66d..2c542c08fb87 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -1303,6 +1303,23 @@ in {
       user = "matrix-synapse";
     };
 
+    services.postgresql = lib.mkIf hasLocalPostgresDB {
+      ensureUsers = [{
+        name = cfg.settings.database.args.user;
+      }];
+      ensureDatabases = [
+        {
+          name = cfg.settings.database.args.database;
+          withOptions = {
+            owner = cfg.settings.database.args.user;
+            template = "template0";
+            encoding = "UTF8";
+            locale = "C";
+          };
+        }
+      ];
+    };
+
     environment.systemPackages = lib.optionals cfg.enableRegistrationScript [
       registerNewMatrixUser
     ];
