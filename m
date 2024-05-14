From: "oo-infty" <oo-infty@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/lx-music-sync-server: init module
Date: Tue, 14 May 2024 11:41:20 +0000
Message-ID: <311637.patch.b682b9425822@nixpkgs.nixlore.dev>
In-Reply-To: <311637@nixpkgs.nixlore.dev>
References: <311637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311637/commits/b682b9425822aa3f01ade2336e9dcc22c1ec68d6
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a module for lx-music-sync-server.
---
 .../manual/release-notes/rl-2405.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../web-apps/lx-music-sync-server.nix         | 305 ++++++++++++++++++
 3 files changed, 308 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/lx-music-sync-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 72f24f5e1905..6914307afedf 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -217,6 +217,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [keto](https://www.ory.sh/keto/), a permission & access control server, the first open source implementation of ["Zanzibar: Google's Consistent, Global Authorization System"](https://research.google/pubs/zanzibar-googles-consistent-global-authorization-system/).
 
+- [lx-music-sync-server](https://github.com/lyswhut/lx-music-sync-server), a data synchronization service of [LX Music](https://github.com/lyswhut/lx-music-desktop) running on Node.js.
+
 ## Backward Incompatibilities {#sec-release-24.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b14b83a8119a..64251043aa2a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1377,6 +1377,7 @@
   ./services/web-apps/lanraragi.nix
   ./services/web-apps/lemmy.nix
   ./services/web-apps/limesurvey.nix
+  ./services/web-apps/lx-music-sync-server.nix
   ./services/web-apps/mainsail.nix
   ./services/web-apps/mastodon.nix
   ./services/web-apps/matomo.nix
diff --git a/nixos/modules/services/web-apps/lx-music-sync-server.nix b/nixos/modules/services/web-apps/lx-music-sync-server.nix
new file mode 100644
index 000000000000..8a5a8c75fa6f
--- /dev/null
+++ b/nixos/modules/services/web-apps/lx-music-sync-server.nix
@@ -0,0 +1,305 @@
+{ config
+, lib
+, pkgs
+, ...
+}:
+
+let
+  cfg = config.services.lx-music-sync-server;
+
+  accountOption = { name, ... }: {
+    options = {
+      name = lib.mkOption {
+        type = lib.types.strMatching "[a-zA-Z0-9_]+";
+        default = name;
+        defaultText = ''
+          config.services.lx-music-sync-server.account.<name>
+        '';
+        description = ''
+          Name of a user of the synchronization service. Only alphabets, digits
+          and underscores are allowed.
+        '';
+      };
+
+      password = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          The corresponding user's password. Warning: it will be world-readable
+          in /nix/store.
+        '';
+      };
+
+      passwordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "/run/secrets/lx-music-sync-server-password";
+        description = ''
+          The file from which a user's password is loaded.
+        '';
+      };
+
+      maxSnapshotNum = lib.mkOption {
+        type = lib.types.ints.positive;
+        default = cfg.maxSnapshotNum;
+        defaultText = ''
+          config.services.lx-music-sync-server.maxSnapshotNum
+        '';
+        description = ''
+          The user-specific maximum number of snapshots.
+        '';
+      };
+
+      listAddMusicLocation = lib.mkOption {
+        type = lib.types.enum [ "top" "bottom" ];
+        default = cfg.listAddMusicLocation;
+        defaultText = ''
+          config.services.lx-music-sync-server.listAddMusicLocation
+        '';
+        description = ''
+          The user-specific location of a newly added music.
+        '';
+      };
+    };
+  };
+
+  logDir = if cfg.logDir == null
+    then "%L/lx-music-sync-server"
+    else cfg.logDir;
+
+  dataDir = if cfg.logDir == null
+    then "%S/lx-music-sync-server"
+    else cfg.dataDir;
+in {
+  ###### interface
+
+  options.services.lx-music-sync-server = {
+    enable = lib.mkEnableOption
+      ("Data synchronization service of LX Music running on Node.js");
+
+    package = lib.mkPackageOption pkgs "lx-music-sync-server" {};
+
+    name = lib.mkOption {
+      type = lib.types.str;
+      default = "LX Music Sync Server";
+      description = ''
+        The name of the synchronization service.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9527;
+      description = ''
+        Port for theh server to listen on.
+      '';
+    };
+
+    ip = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = ''
+        The IP address for the service to bind. Use 127.0.0.1 by default. Use
+        0.0.0.0 to accept all IPv4 requests. Or use :: to accept all requests
+        including IPv4 and IPv6.
+      '';
+    };
+
+    proxy = {
+      enable = lib.mkEnableOption ("Whether to enable support for reverse proxy");
+
+      header = lib.mkOption {
+        type = lib.types.str;
+        default = "x-real-ip";
+        description = ''
+          The request header's field from which the client's real IP is obtained.
+        '';
+      };
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "lx-music-sync-server";
+      description = ''
+        The user to run lx-music-sync-server as.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "lx-music-sync-server";
+      description = ''
+        The group to run lx-music-sync-server under.
+      '';
+    };
+
+    logDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "/var/lx-music-sync-server/";
+      description = ''
+        The directory to which the service's log writes.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "/var/lib/lx-music-sync-server/";
+      description = ''
+        The directory where the service's data is stored.
+      '';
+    };
+
+    maxSnapshotNum = lib.mkOption {
+      type = lib.types.ints.positive;
+      default = 10;
+      description = ''
+        The maximum number of snapshots. This option can be overridden by
+        account-specific configurations.
+      '';
+    };
+
+    listAddMusicLocation = lib.mkOption {
+      type = lib.types.enum [ "top" "bottom" ];
+      default = "top";
+      description = ''
+        The location of a newly added music. This option can be overridden by
+        account-specific configurations.
+      '';
+    };
+
+    accounts = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule accountOption);
+      default = {};
+      example = lib.literalExpression ''
+        {
+          user1 = {
+            passwordFile = "/path/to/password";
+            maxSnapshotNum = 10;
+            listAddMusicLocation = "top";
+          };
+        }
+      '';
+      description = ''
+        Configurations of all accounts. Note that usernames should only contain
+        alphabets, digits and underscores. The password of each user should be
+        unique.
+      '';
+    };
+  };
+
+  ###### implementation
+
+  config = lib.mkIf cfg.enable {
+    warnings = builtins.concatMap
+      (account: lib.optional
+        (account.password != null)
+        "The password of lx-music-sync-server user ${account.name} will be world-readable in /nix/store")
+      (builtins.attrValues cfg.accounts);
+
+    assertions =
+      let
+        buildAssertion = account: [
+          {
+            assertion = lib.or (account.password != null) (account.passwordFile != null);
+            message = "Neither a password nor a password file is set for lx-music-sync-server user ${account.name}";
+          }
+        ];
+      in
+      builtins.concatMap buildAssertion (builtins.attrValues cfg.accounts);
+
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      group = cfg.group;
+      description = "lx-music-sync-server service user";
+    };
+
+    users.groups.${cfg.group} = {};
+
+    systemd.tmpfiles.settings."10-lx-music-sync-server" = {
+      ${dataDir}.d = {
+        inherit (cfg) user;
+        group = config.users.users.${cfg.user}.group;
+      };
+      ${logDir}.d = {
+        inherit (cfg) user;
+        group = config.users.users.${cfg.user}.group;
+      };
+    };
+
+    systemd.services.lx-music-sync-server = {
+      description = "LX Music Sync Server daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        PORT = builtins.toString cfg.port;
+        BIND_IP = cfg.ip;
+        PROXY_HEADER = lib.mkIf cfg.proxy.enable cfg.proxy.header;
+        LOG_PATH = logDir;
+        DATA_PATH = dataDir;
+        MAX_SNAPSHOT_NUM = builtins.toString cfg.maxSnapshotNum;
+        LIST_ADD_MUSIC_LOCATION_TYPE = cfg.listAddMusicLocation;
+      };
+
+      script = let
+        convertAccountConfig = account: {
+          inherit (account) maxSnapshotNum;
+          password = if account.passwordFile != null
+            then ''$(cat ${account.passwordFile})''
+            else account.password;
+          "list.addMusicLocationType" = account.listAddMusicLocation;
+        };
+        buildEnvKeyValue = name: value: {
+          name = "LX_USER_${name}";
+          value = "${(builtins.toJSON (convertAccountConfig value))}";
+        };
+        exportEnvCmd = builtins.concatStringsSep
+          "\n"
+          (builtins.map
+            ({ name, value }: ''export ${name}=${lib.escapeShellArg value}'')
+            (lib.mapAttrsToList buildEnvKeyValue cfg.accounts));
+      in ''
+        ${exportEnvCmd}
+
+        ${cfg.package}/bin/lx-music-sync-server
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = config.users.users.${cfg.user}.group;
+        LogsDirectory = logDir;
+        StateDirectory = dataDir;
+        WorkDirectory = cfg.package;
+        ReadWritePaths = "-${dataDir} -${logDir}";
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        DeviceAllow = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = "0007";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ oo-infty ];
+}
