From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: add ops option
Date: Sun, 17 Nov 2024 20:23:05 +0000
Message-ID: <356797.patch.5ee3a484818b@nixpkgs.nixlore.dev>
In-Reply-To: <356797@nixpkgs.nixlore.dev>
References: <356797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356797/commits/5ee3a484818bcbab7f57ed635e8fe84d3ec28ed1
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/games/minecraft-server.nix       | 56 +++++++++++++++++++
 nixos/tests/minecraft-server.nix              | 13 +++++
 2 files changed, 69 insertions(+)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index e92db9c1c11a..e828fb9fefcd 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -13,6 +13,8 @@ let
     eula=true
   '';
 
+  opsFile = pkgs.writeText "ops.json" (builtins.toJSON cfg.ops);
+
   whitelistFile = pkgs.writeText "whitelist.json" (
     builtins.toJSON (
       lib.mapAttrsToList (n: v: {
@@ -83,6 +85,7 @@ in
         description = ''
           Whether to use a declarative Minecraft server configuration.
           Only if set to `true`, the options
+          {option}`services.minecraft-server.ops`,
           {option}`services.minecraft-server.whitelist` and
           {option}`services.minecraft-server.serverProperties` will be
           applied.
@@ -114,6 +117,57 @@ in
         '';
       };
 
+      ops = lib.mkOption {
+        type =
+          let
+            minecraftUUID =
+              lib.types.strMatching "[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"
+              // {
+                description = "Minecraft UUID";
+              };
+          in
+          lib.types.listOf (
+            lib.types.submodule {
+              options = {
+                name = lib.mkOption {
+                  description = "Minecraft username of the operator";
+                  type = lib.types.str;
+                };
+                uuid = lib.mkOption {
+                  description = "Minecraft uuid of the operator.  You can use https://mcuuid.net/ to get a Minecraft UUID for a username.";
+                  type = minecraftUUID;
+                };
+                level = lib.mkOption {
+                  type = lib.types.ints.between 1 4;
+                  description = "operator level to give the user (1: moderator; 2: gamemaster; 3: admin; 4: owner)";
+                  default = 4;
+                };
+                bypassesPlayerLimit = lib.mkOption {
+                  type = lib.types.bool;
+                  default = false;
+                  description = "If true, this user can connect to the server even if max-players (defined in serverProperties) has been reached";
+                };
+              };
+            }
+          );
+        default = [ ];
+        description = ''
+          Operators. Only has an effect when
+          {option}`services.minecraft-server.declarative` is
+          `true`.
+        '';
+        example = lib.literalExpression ''
+          [
+            {
+              name = "username1";
+              uuid = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
+              level = 3;
+              bypassesPlayerLimit = true;
+            }
+          };
+        '';
+      };
+
       whitelist = lib.mkOption {
         type =
           let
@@ -270,12 +324,14 @@ in
 
               # Was declarative before, no need to back up anything
               ln -sf ${whitelistFile} whitelist.json
+                ln -sf ${opsFile} ops.json
               cp -f ${serverPropertiesFile} server.properties
 
             else
 
               # Declarative for the first time, backup stateful files
               ln -sb --suffix=.stateful ${whitelistFile} whitelist.json
+                ln -sb --suffix=.stateful ${opsFile} ops.json
               cp -b --suffix=.stateful ${serverPropertiesFile} server.properties
 
               # server.properties must have write permissions, because every time
diff --git a/nixos/tests/minecraft-server.nix b/nixos/tests/minecraft-server.nix
index 32d4619cd5cd..b737cf505c4c 100644
--- a/nixos/tests/minecraft-server.nix
+++ b/nixos/tests/minecraft-server.nix
@@ -30,6 +30,19 @@ in
           "rcon.password" = rcon-pass;
           "rcon.port" = rcon-port;
         };
+        ops = [
+          # not real users, just random UUIDs
+          {
+            name = "TestUser1";
+            uuid = "74e97cae-d9c5-483f-a7ab-c90389975955";
+            level = 1;
+            bypassesPlayerLimit = true;
+          }
+          {
+            name = "TestUser2";
+            uuid = "c95bf5db-6181-4787-a44c-cbd23598f262";
+          }
+        ];
       };
 
       virtualisation.memorySize = 2047;
