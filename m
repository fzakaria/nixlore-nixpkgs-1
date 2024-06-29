From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/parsoid: Remove
Date: Sat, 29 Jun 2024 01:30:29 +0000
Message-ID: <323278.patch.4b3cdf2dbfb5@nixpkgs.nixlore.dev>
In-Reply-To: <323278@nixpkgs.nixlore.dev>
References: <323278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323278/commits/4b3cdf2dbfb5e15bbea670f47989231168df11fb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://www.mediawiki.org/wiki/Parsoid, the version of parsoid that
this module is based on is deprecated, and does not work with modern
MediaWiki installations as they include the modern version of Parsoid
internally.
---
 .../manual/release-notes/rl-2411.section.md   |   5 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/services/misc/parsoid.nix       | 129 ------------------
 3 files changed, 5 insertions(+), 130 deletions(-)
 delete mode 100644 nixos/modules/services/misc/parsoid.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a28ae62468c0..9695454de585 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -151,6 +151,11 @@
 
 - `/share/nano` is now only linked when `programs.nano.enable` is enabled.
 
+- The `parsoid` service has been removed, along with its associated package,
+  as it's been deprecated by Wikimedia. Current versions of MediaWiki include
+  the new version of Parsoid as an internal dependendency via Composer, so this
+  service is no longer needed.
+
 - `libe57format` has been updated to `>= 3.0.0`, which contains some backward-incompatible API changes. See the [release note](https://github.com/asmaloney/libE57Format/releases/tag/v3.0.0) for more details.
 
 - `gitlab` deprecated support for *runner registration tokens* in GitLab 16.0, disabled their support in GitLab 17.0 and will
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eb2f049985c9..65a644e65ce2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -783,7 +783,6 @@
   ./services/misc/owncast.nix
   ./services/misc/packagekit.nix
   ./services/misc/paperless.nix
-  ./services/misc/parsoid.nix
   ./services/misc/persistent-evdev.nix
   ./services/misc/pghero.nix
   ./services/misc/pinnwand.nix
diff --git a/nixos/modules/services/misc/parsoid.nix b/nixos/modules/services/misc/parsoid.nix
deleted file mode 100644
index a1935d202172..000000000000
--- a/nixos/modules/services/misc/parsoid.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  cfg = config.services.parsoid;
-
-  parsoid = pkgs.nodePackages.parsoid;
-
-  confTree = {
-    worker_heartbeat_timeout = 300000;
-    logging = { level = "info"; };
-    services = [{
-      module = "lib/index.js";
-      entrypoint = "apiServiceWorker";
-      conf = {
-        mwApis = map (x: if isAttrs x then x else { uri = x; }) cfg.wikis;
-        serverInterface = cfg.interface;
-        serverPort = cfg.port;
-      };
-    }];
-  };
-
-  confFile = pkgs.writeText "config.yml" (builtins.toJSON (recursiveUpdate confTree cfg.extraConfig));
-
-in
-{
-  imports = [
-    (mkRemovedOptionModule [ "services" "parsoid" "interwikis" ] "Use services.parsoid.wikis instead")
-  ];
-
-  ##### interface
-
-  options = {
-
-    services.parsoid = {
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable Parsoid -- bidirectional
-          wikitext parser.
-        '';
-      };
-
-      wikis = mkOption {
-        type = types.listOf (types.either types.str types.attrs);
-        example = [ "http://localhost/api.php" ];
-        description = ''
-          Used MediaWiki API endpoints.
-        '';
-      };
-
-      workers = mkOption {
-        type = types.int;
-        default = 2;
-        description = ''
-          Number of Parsoid workers.
-        '';
-      };
-
-      interface = mkOption {
-        type = types.str;
-        default = "127.0.0.1";
-        description = ''
-          Interface to listen on.
-        '';
-      };
-
-      port = mkOption {
-        type = types.port;
-        default = 8000;
-        description = ''
-          Port to listen on.
-        '';
-      };
-
-      extraConfig = mkOption {
-        type = types.attrs;
-        default = {};
-        description = ''
-          Extra configuration to add to parsoid configuration.
-        '';
-      };
-
-    };
-
-  };
-
-  ##### implementation
-
-  config = mkIf cfg.enable {
-
-    systemd.services.parsoid = {
-      description = "Bidirectional wikitext parser";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      serviceConfig = {
-        ExecStart = "${parsoid}/lib/node_modules/parsoid/bin/server.js -c ${confFile} -n ${toString cfg.workers}";
-
-        DynamicUser = true;
-        User = "parsoid";
-        Group = "parsoid";
-
-        CapabilityBoundingSet = "";
-        NoNewPrivileges = true;
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        PrivateTmp = true;
-        PrivateDevices = true;
-        ProtectHostname = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
-        RestrictNamespaces = true;
-        LockPersonality = true;
-        #MemoryDenyWriteExecute = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        RemoveIPC = true;
-      };
-    };
-
-  };
-
-}
