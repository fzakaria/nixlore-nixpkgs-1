From: "Charlie Collard" <charliecollard0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.factorio: add whitelist support
Date: Mon, 21 Oct 2024 08:46:15 +0000
Message-ID: <350188.patch.7e7aa40829c3@nixpkgs.nixlore.dev>
In-Reply-To: <350188@nixpkgs.nixlore.dev>
References: <350188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350188/commits/7e7aa40829c38f9681fdcfdd3115aaec11b754d6
X-GitHub-Login: charlie-collard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new option `whitelist` to the `services.factorio` module to configure players allowed to connect to the server.

```
factorio --help

...
 Server options:
      --port N                  network port to use
      --bind ADDRESS[:PORT]     IP address (and optionally port) to bind to
      --rcon-port N             Port to use for RCON
      --rcon-bind ADDRESS:PORT  IP address and port to use for RCON
      --rcon-password PASSWORD  Password for RCON
      --server-settings FILE    Path to file with server settings. See
                                data/server-settings.example.json
      --use-server-whitelist    If the whitelist should be used.
      --use-authserver-bans     Verify that connecting players are not banned
                                from multiplayer and inform Factorio.com
                                about ban/unban commands.
      --server-whitelist FILE   Path to file with server whitelist.
      --server-banlist FILE     Path to file with server banlist.
      --server-adminlist FILE   Path to file with server adminlist.
      --console-log FILE        Path to file where a copy of the server's log
                                will be stored
      --server-id FILE          Path where server ID will be stored or read
                                from
```
---
 nixos/modules/services/games/factorio.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index a9a4f386e060..1ccef1be1e59 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -37,6 +37,7 @@ let
   serverSettingsString = builtins.toJSON (lib.filterAttrsRecursive (n: v: v != null) serverSettings);
   serverSettingsFile = pkgs.writeText "server-settings.json" serverSettingsString;
   serverAdminsFile = pkgs.writeText "server-adminlist.json" (builtins.toJSON cfg.admins);
+  serverWhitelistFile = pkgs.writeText "server-whitelist.json" (builtins.toJSON cfg.whitelist);
   modDir = pkgs.factorio-utils.mkModDirDrv cfg.mods cfg.mods-dat;
 in
 {
@@ -68,6 +69,15 @@ in
         '';
       };
 
+      whitelist = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [];
+        example = [ "username" ];
+        description = ''
+          List of players who will be allowed to access the server. Leave empty to allow access to everyone.
+        '';
+      };
+
       openFirewall = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -299,6 +309,8 @@ in
           (lib.optionalString cfg.loadLatestSave "--start-server-load-latest")
           (lib.optionalString (cfg.mods != []) "--mod-directory=${modDir}")
           (lib.optionalString (cfg.admins != []) "--server-adminlist=${serverAdminsFile}")
+          (lib.optionalString (cfg.whitelist != []) "--use-server-whitelist")
+          (lib.optionalString (cfg.whitelist != []) "--server-whitelist=${serverWhitelistFile}")
         ];
 
         # Sandboxing
