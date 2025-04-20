From: "Yeshey" <41551785+Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] new minetest module
Date: Sun, 20 Apr 2025 19:03:14 +0000
Message-ID: <400372.patch.cb9c5f6e89a1@nixpkgs.nixlore.dev>
In-Reply-To: <400372@nixpkgs.nixlore.dev>
References: <400372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400372/commits/cb9c5f6e89a1f51c1b8139e9421fea7a70247f07
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also set ENABLE_PROMETHEUS to false because multiple instances won't work out of the box with it, and it is the default option in upstream luanti. MOre details in this discussion: https://github.com/NixOS/nixpkgs/issues/383670

Still need to:
- Add an assert somewhere because of the module change
- rename to luanti
- test
---
 .../services/games/minetest-server.nix        | 280 +++++++++---------
 pkgs/by-name/lu/luanti/package.nix            |   2 +-
 2 files changed, 144 insertions(+), 138 deletions(-)

diff --git a/nixos/modules/services/games/minetest-server.nix b/nixos/modules/services/games/minetest-server.nix
index 52a2b31fc622..f0be5c10a77b 100644
--- a/nixos/modules/services/games/minetest-server.nix
+++ b/nixos/modules/services/games/minetest-server.nix
@@ -22,8 +22,7 @@ let
     ) ''""" can't be on its own line in a minetest config.'';
     "${name} = \"\"\"\n${value}\n\"\"\"\n";
 
-  toConf =
-    values:
+  toConf = values:
     lib.concatStrings (
       lib.mapAttrsToList (
         name: value:
@@ -37,148 +36,155 @@ let
               toConfMultiline name value
             else
               "${name} = ${value}\n";
-        }
-        .${builtins.typeOf value}
+        }.${builtins.typeOf value}
       ) values
     );
 
-  cfg = config.services.minetest-server;
-  flag =
-    val: name:
-    lib.optionals (val != null) [
-      "--${name}"
-      "${toString val}"
-    ];
-
-  flags =
-    [
-      "--server"
-    ]
-    ++ (
-      if cfg.configPath != null then
-        [
-          "--config"
-          cfg.configPath
-        ]
-      else
-        [
-          "--config"
-          (builtins.toFile "minetest.conf" (toConf cfg.config))
-        ]
-    )
-    ++ (flag cfg.gameId "gameid")
-    ++ (flag cfg.world "world")
-    ++ (flag cfg.logPath "logfile")
-    ++ (flag cfg.port "port")
-    ++ cfg.extraArgs;
-in
-{
-  options = {
-    services.minetest-server = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "If enabled, starts a Minetest Server.";
-      };
-
-      gameId = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = null;
-        description = ''
-          Id of the game to use. To list available games run
-          `minetestserver --gameid list`.
-
-          If only one game exists, this option can be null.
-        '';
-      };
-
-      world = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          Name of the world to use. To list available worlds run
-          `minetestserver --world list`.
-
-          If only one world exists, this option can be null.
-        '';
-      };
-
-      configPath = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          Path to the config to use.
-
-          If set to null, the config of the running user will be used:
-          `~/.minetest/minetest.conf`.
-        '';
+  flag = val: name: lib.optionals (val != null) ["--${name}" (toString val)];
+in {
+  options.services.minetest-server = lib.mkOption {
+    type = lib.types.attrsOf (lib.types.submodule {
+      options = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Whether to enable this Minetest server instance.";
+        };
+
+        package = lib.mkOption {
+          type = lib.types.package;
+          default = pkgs.minetest;
+          defaultText = lib.literalExpression "pkgs.minetest";
+          description = "Minetest server package to use";
+        };
+
+        gameId = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = "Game ID to use (run 'minetestserver --gameid list' for options). If not set and there is only one game in the server folder, will use that.";
+        };
+
+        world = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = "World directory name to use";
+        };
+
+        configPath = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "Path to custom config file";
+        };
+
+        config = lib.mkOption {
+          type = lib.types.attrsOf lib.types.anything;
+          default = {};
+          description = "Configuration settings (ignored if configPath is set). All options here: https://github.com/minetest/minetest/blob/master/minetest.conf.example";
+        };
+
+        logPath = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "Path to log file (null for stdout)";
+        };
+
+        port = lib.mkOption {
+          type = lib.types.port;
+          default = 30000;
+          description = "Port to listen on (default: 30000)";
+        };
+
+        openFirewall = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Whether to open the UDP port in the firewall for this instance.";
+        };
+
+        extraArgs = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [];
+          description = "Additional command-line arguments";
+        };
+
+        fetchGame = lib.mkOption {
+          type = lib.types.nullOr lib.types.package;
+          default = pkgs.fetchFromGitHub {
+            owner = "luanti-org";
+            repo  = "minetest_game";
+            rev   = "838ad60";  # latest commit on Apr 19, 2025
+            sha256 = "sha256-UVKsbfOQG5WD2/w6Yxdn6bMfgcexs09OBY+wdWtNuE0=";
+          };
+          description = "Derivation containing game files";
+          #example = 
+        };
       };
+    });
+    default = {};
+    description = "Multiple Minetest server instances";
+  };
 
-      config = lib.mkOption {
-        type = lib.types.attrsOf lib.types.anything;
-        default = { };
-        description = ''
-          Settings to add to the minetest config file.
-
-          This option is ignored if `configPath` is set.
-        '';
-      };
-
-      logPath = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        default = null;
-        description = ''
-          Path to logfile for logging.
-
-          If set to null, logging will be output to stdout which means
-          all output will be caught by systemd.
-        '';
-      };
-
-      port = lib.mkOption {
-        type = lib.types.nullOr lib.types.int;
-        default = null;
-        description = ''
-          Port number to bind to.
-
-          If set to null, the default 30000 will be used.
+  config = let
+    cfg = config.services.minetest-server;
+    enabledInstances = lib.filterAttrs (_: ic: ic.enable) cfg;
+  in lib.mkIf (enabledInstances != {}) {
+    networking.firewall.allowedUDPPorts = lib.concatMap (ic: # open firewall
+      lib.optional ic.openFirewall ic.port
+    ) (lib.attrValues enabledInstances);
+
+  systemd.services = lib.mapAttrs' (name: instanceCfg: {
+      name = "minetest-server-${name}";
+      value = {
+        description = "minetest Server Instance: ${name}";
+        wantedBy = ["multi-user.target"];
+        after = ["network.target"];
+
+        serviceConfig = {
+          DynamicUser = true;
+          StateDirectory = "minetest-${name}"; # will be /var/lib/minetest-${name}
+          Restart = "always";
+          WorkingDirectory = "/var/lib/minetest-${name}";
+        };
+        environment = {
+          HOME = "/var/lib/minetest-${name}";
+        };
+
+        preStart = let
+          fetchGame = instanceCfg.fetchGame;
+        in ''
+          #!${pkgs.bash}/bin/bash
+          set -euo pipefail
+          target_dir="/var/lib/minetest-${name}/.minetest/games/${instanceCfg.gameId}"
+          mkdir -p "$target_dir"
+
+          # Directory source (fetchFromGitHub/fetchgit)
+          ${pkgs.rsync}/bin/rsync -a --delete \
+            "${fetchGame}/" \
+            "$target_dir/"
         '';
-      };
 
-      extraArgs = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        default = [ ];
-        description = ''
-          Additional command line flags to pass to the minetest executable.
+        script = let
+          flags = [
+              "--server"
+            ]
+            ++ (if instanceCfg.configPath != null then [
+              "--config" instanceCfg.configPath
+            ] else [
+              "--config" (builtins.toFile "minetest-${name}.conf" (toConf instanceCfg.config))
+            ])
+            ++ (flag instanceCfg.gameId "gameid")
+            ++ (if instanceCfg.world != null then
+                  [ "--world"   "worlds/${instanceCfg.world}" ]
+                else
+                  []
+              )
+            ++ (flag instanceCfg.logPath "logfile")
+            ++ (flag instanceCfg.port "port")
+            ++ instanceCfg.extraArgs;
+        in ''
+          cd "$STATE_DIRECTORY"
+          exec ${instanceCfg.package}/bin/minetest ${lib.escapeShellArgs flags}
         '';
       };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    users.users.minetest = {
-      description = "Minetest Server Service user";
-      home = "/var/lib/minetest";
-      createHome = true;
-      uid = config.ids.uids.minetest;
-      group = "minetest";
-    };
-    users.groups.minetest.gid = config.ids.gids.minetest;
-
-    systemd.services.minetest-server = {
-      description = "Minetest Server Service";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig.Restart = "always";
-      serviceConfig.User = "minetest";
-      serviceConfig.Group = "minetest";
-
-      script = ''
-        cd /var/lib/minetest
-
-        exec ${pkgs.minetest}/bin/minetest ${lib.escapeShellArgs flags}
-      '';
-    };
+    }) enabledInstances;
   };
-}
+}
\ No newline at end of file
diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index ee275ba8ad1b..754b2c304a69 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_CLIENT" buildClient)
     (lib.cmakeBool "BUILD_SERVER" buildServer)
     (lib.cmakeBool "BUILD_UNITTESTS" (finalAttrs.finalPackage.doCheck or false))
-    (lib.cmakeBool "ENABLE_PROMETHEUS" buildServer)
+    (lib.cmakeBool "ENABLE_PROMETHEUS" false)
     (lib.cmakeBool "USE_SDL2" useSDL2)
     # Ensure we use system libraries
     (lib.cmakeBool "ENABLE_SYSTEM_GMP" true)
