From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.teeworlds: remove `with lib;`
Date: Wed, 28 Aug 2024 22:30:03 +0000
Message-ID: <338053.patch.40d905935e0d@nixpkgs.nixlore.dev>
In-Reply-To: <338053@nixpkgs.nixlore.dev>
References: <338053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338053/commits/40d905935e0d2b5ff9515c4426a2931b7099a15b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/teeworlds.nix | 143 ++++++++++-----------
 1 file changed, 70 insertions(+), 73 deletions(-)

diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
index b9ed49937a7f..b21fe008896a 100644
--- a/nixos/modules/services/games/teeworlds.nix
+++ b/nixos/modules/services/games/teeworlds.nix
@@ -1,13 +1,10 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.teeworlds;
   register = cfg.register;
 
   bool = b: if b != null && b then "1" else "0";
-  optionalSetting = s: setting: optionalString (s != null) "${setting} ${s}";
+  optionalSetting = s: setting: lib.optionalString (s != null) "${setting} ${s}";
   lookup = attrs: key: default: if attrs ? key then attrs."${key}" else default;
 
   inactivePenaltyOptions = {
@@ -86,33 +83,33 @@ let
     sv_vote_kick_bantime ${toString cfg.game.voteKickBanTime}
     sv_vote_kick_min ${toString cfg.game.voteKickMinimumPlayers}
 
-    ${concatStringsSep "\n" cfg.extraOptions}
+    ${lib.concatStringsSep "\n" cfg.extraOptions}
   '';
 
 in
 {
   options = {
     services.teeworlds = {
-      enable = mkEnableOption "Teeworlds Server";
+      enable = lib.mkEnableOption "Teeworlds Server";
 
-      package = mkPackageOption pkgs "teeworlds-server" { };
+      package = lib.mkPackageOption pkgs "teeworlds-server" { };
 
-      openPorts = mkOption {
-        type = types.bool;
+      openPorts = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = "Whether to open firewall ports for Teeworlds.";
       };
 
-      name = mkOption {
-        type = types.str;
+      name = lib.mkOption {
+        type = lib.types.str;
         default = "unnamed server";
         description = ''
           Name of the server.
         '';
       };
 
-      register = mkOption {
-        type = types.bool;
+      register = lib.mkOption {
+        type = lib.types.bool;
         example = true;
         default = false;
         description = ''
@@ -120,40 +117,40 @@ in
         '';
       };
 
-      motd = mkOption {
-        type = types.nullOr types.str;
+      motd = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           The server's message of the day text.
         '';
       };
 
-      password = mkOption {
-        type = types.nullOr types.str;
+      password = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Password to connect to the server.
         '';
       };
 
-      rconPassword = mkOption {
-        type = types.nullOr types.str;
+      rconPassword = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Password to access the remote console. If not set, a randomly generated one is displayed in the server log.
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 8303;
         description = ''
           Port the server will listen on.
         '';
       };
 
-      extraOptions = mkOption {
-        type = types.listOf types.str;
+      extraOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         description = ''
           Extra configuration lines for the {file}`teeworlds.cfg`. See [Teeworlds Documentation](https://www.teeworlds.com/?page=docs&wiki=server_settings).
@@ -162,32 +159,32 @@ in
       };
 
       server = {
-        bindAddr = mkOption {
-          type = types.nullOr types.str;
+        bindAddr = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             The address the server will bind to.
           '';
         };
 
-        enableHighBandwidth = mkOption {
-          type = types.bool;
+        enableHighBandwidth = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Whether to enable high bandwidth mode on LAN servers. This will double the amount of bandwidth required for running the server.
           '';
         };
 
-        hostName = mkOption {
-          type = types.nullOr types.str;
+        hostName = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
           default = null;
           description = ''
             Hostname for the server.
           '';
         };
 
-        inactivePenalty = mkOption {
-          type = types.enum [ "spectator" "spectator/kick" "kick" ];
+        inactivePenalty = lib.mkOption {
+          type = lib.types.enum [ "spectator" "spectator/kick" "kick" ];
           example = "spectator";
           default = "spectator/kick";
           description = ''
@@ -201,48 +198,48 @@ in
           '';
         };
 
-        kickInactiveSpectators = mkOption {
-          type = types.bool;
+        kickInactiveSpectators = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Whether to kick inactive spectators.
           '';
         };
 
-        inactiveTime = mkOption {
-          type = types.ints.unsigned;
+        inactiveTime = lib.mkOption {
+          type = lib.types.ints.unsigned;
           default = 3;
           description = ''
             The amount of minutes a client has to idle before it is considered inactive.
           '';
         };
 
-        maxClients = mkOption {
-          type = types.ints.unsigned;
+        maxClients = lib.mkOption {
+          type = lib.types.ints.unsigned;
           default = 12;
           description = ''
             The maximum amount of clients that can be connected to the server at the same time.
           '';
         };
 
-        maxClientsPerIP = mkOption {
-          type = types.ints.unsigned;
+        maxClientsPerIP = lib.mkOption {
+          type = lib.types.ints.unsigned;
           default = 12;
           description = ''
             The maximum amount of clients with the same IP address that can be connected to the server at the same time.
           '';
         };
 
-        skillLevel = mkOption {
-          type = types.enum [ "casual" "normal" "competitive" ];
+        skillLevel = lib.mkOption {
+          type = lib.types.enum [ "casual" "normal" "competitive" ];
           default = "normal";
           description = ''
             The skill level shown in the server browser.
           '';
         };
 
-        enableSpamProtection = mkOption {
-          type = types.bool;
+        enableSpamProtection = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Whether to enable chat spam protection.
@@ -251,8 +248,8 @@ in
       };
 
       game = {
-        gameType = mkOption {
-          type = types.str;
+        gameType = lib.mkOption {
+          type = lib.types.str;
           example = "ctf";
           default = "dm";
           description = ''
@@ -262,8 +259,8 @@ in
           '';
         };
 
-        map = mkOption {
-          type = types.str;
+        map = lib.mkOption {
+          type = lib.types.str;
           example = "ctf5";
           default = "dm1";
           description = ''
@@ -271,16 +268,16 @@ in
           '';
         };
 
-        swapTeams = mkOption {
-          type = types.bool;
+        swapTeams = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Whether to swap teams each round.
           '';
         };
 
-        enableReadyMode = mkOption {
-          type = types.bool;
+        enableReadyMode = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Whether to enable "ready mode"; where players can pause/unpause the game
@@ -288,24 +285,24 @@ in
           '';
         };
 
-        playerSlots = mkOption {
-          type = types.ints.unsigned;
+        playerSlots = lib.mkOption {
+          type = lib.types.ints.unsigned;
           default = 8;
           description = ''
             The amount of slots to reserve for players (as opposed to spectators).
           '';
         };
 
-        enablePowerups = mkOption {
-          type = types.bool;
+        enablePowerups = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Whether to allow powerups such as the ninja.
           '';
         };
 
-        scoreLimit = mkOption {
-          type = types.ints.unsigned;
+        scoreLimit = lib.mkOption {
+          type = lib.types.ints.unsigned;
           example = 400;
           default = 20;
           description = ''
@@ -313,24 +310,24 @@ in
           '';
         };
 
-        restrictSpectators = mkOption {
-          type = types.bool;
+        restrictSpectators = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Whether to restrict access to information such as health, ammo and armour in spectator mode.
           '';
         };
 
-        enableTeamDamage = mkOption {
-          type = types.bool;
+        enableTeamDamage = lib.mkOption {
+          type = lib.types.bool;
           default = false;
           description = ''
             Whether to enable team damage; whether to allow team mates to inflict damage on one another.
           '';
         };
 
-        timeLimit = mkOption {
-          type = types.ints.unsigned;
+        timeLimit = lib.mkOption {
+          type = lib.types.ints.unsigned;
           default = 0;
           description = ''
             Time limit of the game. In cases of equal points, there will be sudden death.
@@ -338,8 +335,8 @@ in
           '';
         };
 
-        tournamentMode = mkOption {
-          type = types.enum [ "disable" "enable" "restrictSpectators" ];
+        tournamentMode = lib.mkOption {
+          type = lib.types.enum [ "disable" "enable" "restrictSpectators" ];
           default = "disable";
           description = ''
             Whether to enable tournament mode. In tournament mode, players join as spectators.
@@ -347,24 +344,24 @@ in
           '';
         };
 
-        enableVoteKick = mkOption {
-          type = types.bool;
+        enableVoteKick = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = ''
             Whether to enable voting to kick players.
           '';
         };
 
-        voteKickBanTime = mkOption {
-          type = types.ints.unsigned;
+        voteKickBanTime = lib.mkOption {
+          type = lib.types.ints.unsigned;
           default = 5;
           description = ''
             The amount of minutes that a player is banned for if they get kicked by a vote.
           '';
         };
 
-        voteKickMinimumPlayers = mkOption {
-          type = types.ints.unsigned;
+        voteKickMinimumPlayers = lib.mkOption {
+          type = lib.types.ints.unsigned;
           default = 5;
           description = ''
             The minimum amount of players required to start a kick vote.
@@ -374,8 +371,8 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    networking.firewall = mkIf cfg.openPorts {
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openPorts {
       allowedUDPPorts = [ cfg.port ];
     };
 
