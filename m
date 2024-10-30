From: "Grayson Head" <grayson@graysonhead.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] factorio: Add rcon paremeters to NixOS module
Date: Wed, 30 Oct 2024 03:30:02 +0000
Message-ID: <352267.patch.e18401119842@nixpkgs.nixlore.dev>
In-Reply-To: <352267@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267/commits/e1840111984258bf3c54a4ecc0541831fbd36421
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 3e89c01dc841..4a7c6b347630 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -283,6 +283,28 @@ in
           Autosaving on connected Windows clients will be disabled regardless of autosave_only_on_server option.
         '';
       };
+
+      rConSettings = lib.mkOption {
+        description = "Rcon submodule";
+        default = null;
+        type = lib.types.nullOr (lib.types.submodule {
+          options = {
+            password = lib.mkOption {
+              type = lib.types.str;
+              description = ''
+              Rcon server password (warning, this password will be visible in the nix store)
+              '';
+            };
+            bindAddress = lib.mkOption {
+              type = lib.types.str;
+              description = ''
+              Bind address for rcon server
+              '';
+              example = "127.0.0.1:25575";
+            };
+          };
+        });
+      };
     };
   };
 
@@ -327,6 +349,8 @@ in
           (playerListOption "server-adminlist" cfg.admins)
           (playerListOption "server-whitelist" cfg.allowedPlayers)
           (lib.optionalString (cfg.allowedPlayers != []) "--use-server-whitelist")
+          (lib.optionalString (cfg.rConSettings != null) "--rcon-password=${cfg.rConSettings.password}")
+          (lib.optionalString (cfg.rConSettings != null) "--rcon-bind=${cfg.rConSettings.bindAddress}")
         ];
 
         # Sandboxing
