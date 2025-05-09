From: "Marcel" <34819524+MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minecraft-server: update outdated links
Date: Fri, 09 May 2025 12:11:16 +0000
Message-ID: <405554.patch.e03123d50835@nixpkgs.nixlore.dev>
In-Reply-To: <405554@nixpkgs.nixlore.dev>
References: <405554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405554/commits/e03123d50835c287a761ee8c47dbbc0fdc2ecc49
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minecraft wiki moved to <https://minecraft.wiki>

https://www.reddit.com/r/Minecraft/comments/16r3y8x/the_minecraft_wiki_has_moved_from_fandom_to/
---
 nixos/modules/services/games/minecraft-server.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index 55061eeccded..a4d82a6779bf 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -45,7 +45,7 @@ let
 
   # To be able to open the firewall, we need to read out port values in the
   # server properties, but fall back to the defaults when those don't exist.
-  # These defaults are from https://minecraft.gamepedia.com/Server.properties#Java_Edition_3
+  # These defaults are from https://minecraft.wiki/w/Server.properties#Java_Edition
   defaultServerPort = 25565;
 
   serverPort = cfg.serverProperties.server-port or defaultServerPort;
@@ -93,10 +93,8 @@ in
         type = lib.types.bool;
         default = false;
         description = ''
-          Whether you agree to
-          [
-          Mojangs EULA](https://account.mojang.com/documents/minecraft_eula). This option must be set to
-          `true` to run Minecraft server.
+          Whether you agree to [Mojangs EULA](https://www.minecraft.net/eula).
+          This option must be set to `true` to run Minecraft server.
         '';
       };
 
@@ -167,10 +165,10 @@ in
           }
         '';
         description = ''
-          Minecraft server properties for the server.properties file. Only has
+          Minecraft server properties forthe server.properties file. Only has
           an effect when {option}`services.minecraft-server.declarative`
           is set to `true`. See
-          <https://minecraft.gamepedia.com/Server.properties#Java_Edition_3>
+          <https://minecraft.wiki/w/Server.properties#Java_Edition>
           for documentation on these values.
         '';
       };
@@ -182,7 +180,7 @@ in
       jvmOpts = lib.mkOption {
         type = lib.types.separatedString " ";
         default = "-Xmx2048M -Xms2048M";
-        # Example options from https://minecraft.gamepedia.com/Tutorials/Server_startup_script
+        # Example options from https://minecraft.wiki/w/Tutorial:Server_startup_script
         example =
           "-Xms4092M -Xmx4092M -XX:+UseG1GC -XX:+CMSIncrementalPacing "
           + "-XX:+CMSClassUnloadingEnabled -XX:ParallelGCThreads=2 "
