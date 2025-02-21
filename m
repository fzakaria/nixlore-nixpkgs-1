From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/servarr: organize files
Date: Fri, 21 Feb 2025 21:45:43 +0000
Message-ID: <384052.patch.4618d53edafe@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052/commits/4618d53edafeefd21ffc6f362b7c5100fd3e1ccb
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 | 12 +--
 nixos/modules/services/misc/lidarr.nix        | 94 -------------------
 nixos/modules/services/misc/prowlarr.nix      | 53 -----------
 nixos/modules/services/misc/radarr.nix        | 86 -----------------
 nixos/modules/services/misc/readarr.nix       | 93 ------------------
 .../modules/services/misc/servarr/lidarr.nix  | 94 +++++++++++++++++++
 .../services/misc/servarr/prowlarr.nix        | 53 +++++++++++
 .../modules/services/misc/servarr/radarr.nix  | 86 +++++++++++++++++
 .../modules/services/misc/servarr/readarr.nix | 93 ++++++++++++++++++
 .../modules/services/misc/servarr/sonarr.nix  | 91 ++++++++++++++++++
 .../services/misc/servarr/whisparr.nix        | 82 ++++++++++++++++
 nixos/modules/services/misc/sonarr.nix        | 91 ------------------
 nixos/modules/services/misc/whisparr.nix      | 82 ----------------
 13 files changed, 505 insertions(+), 505 deletions(-)
 delete mode 100644 nixos/modules/services/misc/lidarr.nix
 delete mode 100644 nixos/modules/services/misc/prowlarr.nix
 delete mode 100644 nixos/modules/services/misc/radarr.nix
 delete mode 100644 nixos/modules/services/misc/readarr.nix
 create mode 100644 nixos/modules/services/misc/servarr/lidarr.nix
 create mode 100644 nixos/modules/services/misc/servarr/prowlarr.nix
 create mode 100644 nixos/modules/services/misc/servarr/radarr.nix
 create mode 100644 nixos/modules/services/misc/servarr/readarr.nix
 create mode 100644 nixos/modules/services/misc/servarr/sonarr.nix
 create mode 100644 nixos/modules/services/misc/servarr/whisparr.nix
 delete mode 100644 nixos/modules/services/misc/sonarr.nix
 delete mode 100644 nixos/modules/services/misc/whisparr.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9dcd3e88bfe8..55c556bc7a29 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -820,7 +820,6 @@
   ./services/misc/klipper.nix
   ./services/misc/languagetool.nix
   ./services/misc/leaps.nix
-  ./services/misc/lidarr.nix
   ./services/misc/lifecycled.nix
   ./services/misc/llama-cpp.nix
   ./services/misc/logkeys.nix
@@ -860,12 +859,9 @@
   ./services/misc/portunus.nix
   ./services/misc/preload.nix
   ./services/misc/private-gpt.nix
-  ./services/misc/prowlarr.nix
   ./services/misc/pufferpanel.nix
   ./services/misc/pykms.nix
-  ./services/misc/radarr.nix
   ./services/misc/radicle.nix
-  ./services/misc/readarr.nix
   ./services/misc/realmd.nix
   ./services/misc/recyclarr.nix
   ./services/misc/redlib.nix
@@ -876,13 +872,18 @@
   ./services/misc/rshim.nix
   ./services/misc/safeeyes.nix
   ./services/misc/sdrplay.nix
+  ./services/misc/servarr/lidarr.nix
+  ./services/misc/servarr/prowlarr.nix
+  ./services/misc/servarr/radarr.nix
+  ./services/misc/servarr/readarr.nix
+  ./services/misc/servarr/sonarr.nix
+  ./services/misc/servarr/whisparr.nix
   ./services/misc/serviio.nix
   ./services/misc/sickbeard.nix
   ./services/misc/signald.nix
   ./services/misc/siproxd.nix
   ./services/misc/snapper.nix
   ./services/misc/soft-serve.nix
-  ./services/misc/sonarr.nix
   ./services/misc/sourcehut
   ./services/misc/spice-autorandr.nix
   ./services/misc/spice-vdagentd.nix
@@ -908,7 +909,6 @@
   ./services/misc/wastebin.nix
   ./services/misc/weechat.nix
   ./services/misc/workout-tracker.nix
-  ./services/misc/whisparr.nix
   ./services/misc/xmrig.nix
   ./services/misc/ytdl-sub.nix
   ./services/misc/zoneminder.nix
diff --git a/nixos/modules/services/misc/lidarr.nix b/nixos/modules/services/misc/lidarr.nix
deleted file mode 100644
index dc46f559c5fe..000000000000
--- a/nixos/modules/services/misc/lidarr.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.lidarr;
-  servarr = import ./servarr/settings-options.nix { inherit lib pkgs; };
-in
-{
-  options = {
-    services.lidarr = {
-      enable = lib.mkEnableOption "Lidarr, a Usenet/BitTorrent music downloader";
-
-      dataDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/lidarr/.config/Lidarr";
-        description = "The directory where Lidarr stores its data files.";
-      };
-
-      package = lib.mkPackageOption pkgs "lidarr" { };
-
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Open ports in the firewall for Lidarr
-        '';
-      };
-
-      settings = servarr.mkServarrSettingsOptions "lidarr" 8686;
-
-      environmentFiles = servarr.mkServarrEnvironmentFiles "lidarr";
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "lidarr";
-        description = ''
-          User account under which Lidarr runs.
-        '';
-      };
-
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = "lidarr";
-        description = ''
-          Group under which Lidarr runs.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.settings."10-lidarr".${cfg.dataDir}.d = {
-      inherit (cfg) user group;
-      mode = "0700";
-    };
-
-    systemd.services.lidarr = {
-      description = "Lidarr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "LIDARR" cfg.settings;
-
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = "${cfg.package}/bin/Lidarr -nobrowser -data='${cfg.dataDir}'";
-        Restart = "on-failure";
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
-
-    users.users = lib.mkIf (cfg.user == "lidarr") {
-      lidarr = {
-        group = cfg.group;
-        home = "/var/lib/lidarr";
-        uid = config.ids.uids.lidarr;
-      };
-    };
-
-    users.groups = lib.mkIf (cfg.group == "lidarr") {
-      lidarr = {
-        gid = config.ids.gids.lidarr;
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
deleted file mode 100644
index d0488241f2d2..000000000000
--- a/nixos/modules/services/misc/prowlarr.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.prowlarr;
-  servarr = import ./servarr/settings-options.nix { inherit lib pkgs; };
-in
-{
-  options = {
-    services.prowlarr = {
-      enable = lib.mkEnableOption "Prowlarr, an indexer manager/proxy for Torrent trackers and Usenet indexers";
-
-      package = lib.mkPackageOption pkgs "prowlarr" { };
-
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Open ports in the firewall for the Prowlarr web interface.";
-      };
-
-      settings = servarr.mkServarrSettingsOptions "prowlarr" 9696;
-
-      environmentFiles = servarr.mkServarrEnvironmentFiles "prowlarr";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.prowlarr = {
-      description = "Prowlarr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings // {
-        HOME = "/var/empty";
-      };
-
-      serviceConfig = {
-        Type = "simple";
-        DynamicUser = true;
-        StateDirectory = "prowlarr";
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
-        Restart = "on-failure";
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/radarr.nix b/nixos/modules/services/misc/radarr.nix
deleted file mode 100644
index 400287d1ffcf..000000000000
--- a/nixos/modules/services/misc/radarr.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.radarr;
-  servarr = import ./servarr/settings-options.nix { inherit lib pkgs; };
-in
-{
-  options = {
-    services.radarr = {
-      enable = lib.mkEnableOption "Radarr, a UsetNet/BitTorrent movie downloader";
-
-      package = lib.mkPackageOption pkgs "radarr" { };
-
-      dataDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/radarr/.config/Radarr";
-        description = "The directory where Radarr stores its data files.";
-      };
-
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Open ports in the firewall for the Radarr web interface.";
-      };
-
-      settings = servarr.mkServarrSettingsOptions "radarr" 7878;
-
-      environmentFiles = servarr.mkServarrEnvironmentFiles "radarr";
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "radarr";
-        description = "User account under which Radarr runs.";
-      };
-
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = "radarr";
-        description = "Group under which Radarr runs.";
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.settings."10-radarr".${cfg.dataDir}.d = {
-      inherit (cfg) user group;
-      mode = "0700";
-    };
-
-    systemd.services.radarr = {
-      description = "Radarr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "RADARR" cfg.settings;
-
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = "${cfg.package}/bin/Radarr -nobrowser -data='${cfg.dataDir}'";
-        Restart = "on-failure";
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
-
-    users.users = lib.mkIf (cfg.user == "radarr") {
-      radarr = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        uid = config.ids.uids.radarr;
-      };
-    };
-
-    users.groups = lib.mkIf (cfg.group == "radarr") {
-      radarr.gid = config.ids.gids.radarr;
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/readarr.nix b/nixos/modules/services/misc/readarr.nix
deleted file mode 100644
index f10cc8847ab9..000000000000
--- a/nixos/modules/services/misc/readarr.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.readarr;
-  servarr = import ./servarr/settings-options.nix { inherit lib pkgs; };
-in
-{
-  options = {
-    services.readarr = {
-      enable = lib.mkEnableOption "Readarr, a Usenet/BitTorrent ebook downloader";
-
-      dataDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/readarr/";
-        description = "The directory where Readarr stores its data files.";
-      };
-
-      package = lib.mkPackageOption pkgs "readarr" { };
-
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Open ports in the firewall for Readarr
-        '';
-      };
-
-      settings = servarr.mkServarrSettingsOptions "readarr" 8787;
-
-      environmentFiles = servarr.mkServarrEnvironmentFiles "readarr";
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "readarr";
-        description = ''
-          User account under which Readarr runs.
-        '';
-      };
-
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = "readarr";
-        description = ''
-          Group under which Readarr runs.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.settings."10-readarr".${cfg.dataDir}.d = {
-      inherit (cfg) user group;
-      mode = "0700";
-    };
-
-    systemd.services.readarr = {
-      description = "Readarr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "READARR" cfg.settings;
-
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = "${cfg.package}/bin/Readarr -nobrowser -data='${cfg.dataDir}'";
-        Restart = "on-failure";
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
-
-    users.users = lib.mkIf (cfg.user == "readarr") {
-      readarr = {
-        description = "Readarr service";
-        home = cfg.dataDir;
-        group = cfg.group;
-        isSystemUser = true;
-      };
-    };
-
-    users.groups = lib.mkIf (cfg.group == "readarr") {
-      readarr = { };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
new file mode 100644
index 000000000000..09df550fb2cd
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/lidarr.nix
@@ -0,0 +1,94 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.lidarr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  options = {
+    services.lidarr = {
+      enable = lib.mkEnableOption "Lidarr, a Usenet/BitTorrent music downloader";
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/lidarr/.config/Lidarr";
+        description = "The directory where Lidarr stores its data files.";
+      };
+
+      package = lib.mkPackageOption pkgs "lidarr" { };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for Lidarr
+        '';
+      };
+
+      settings = servarr.mkServarrSettingsOptions "lidarr" 8686;
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "lidarr";
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "lidarr";
+        description = ''
+          User account under which Lidarr runs.
+        '';
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "lidarr";
+        description = ''
+          Group under which Lidarr runs.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-lidarr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
+    systemd.services.lidarr = {
+      description = "Lidarr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = servarr.mkServarrSettingsEnvVars "LIDARR" cfg.settings;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = "${cfg.package}/bin/Lidarr -nobrowser -data='${cfg.dataDir}'";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "lidarr") {
+      lidarr = {
+        group = cfg.group;
+        home = "/var/lib/lidarr";
+        uid = config.ids.uids.lidarr;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "lidarr") {
+      lidarr = {
+        gid = config.ids.gids.lidarr;
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
new file mode 100644
index 000000000000..dcf5b18005b4
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -0,0 +1,53 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.prowlarr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  options = {
+    services.prowlarr = {
+      enable = lib.mkEnableOption "Prowlarr, an indexer manager/proxy for Torrent trackers and Usenet indexers";
+
+      package = lib.mkPackageOption pkgs "prowlarr" { };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for the Prowlarr web interface.";
+      };
+
+      settings = servarr.mkServarrSettingsOptions "prowlarr" 9696;
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "prowlarr";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.prowlarr = {
+      description = "Prowlarr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings // {
+        HOME = "/var/empty";
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        DynamicUser = true;
+        StateDirectory = "prowlarr";
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/servarr/radarr.nix b/nixos/modules/services/misc/servarr/radarr.nix
new file mode 100644
index 000000000000..9ca4b889de63
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/radarr.nix
@@ -0,0 +1,86 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.radarr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  options = {
+    services.radarr = {
+      enable = lib.mkEnableOption "Radarr, a UsetNet/BitTorrent movie downloader";
+
+      package = lib.mkPackageOption pkgs "radarr" { };
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/radarr/.config/Radarr";
+        description = "The directory where Radarr stores its data files.";
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for the Radarr web interface.";
+      };
+
+      settings = servarr.mkServarrSettingsOptions "radarr" 7878;
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "radarr";
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "radarr";
+        description = "User account under which Radarr runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "radarr";
+        description = "Group under which Radarr runs.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-radarr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
+    systemd.services.radarr = {
+      description = "Radarr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = servarr.mkServarrSettingsEnvVars "RADARR" cfg.settings;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = "${cfg.package}/bin/Radarr -nobrowser -data='${cfg.dataDir}'";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "radarr") {
+      radarr = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        uid = config.ids.uids.radarr;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "radarr") {
+      radarr.gid = config.ids.gids.radarr;
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/servarr/readarr.nix b/nixos/modules/services/misc/servarr/readarr.nix
new file mode 100644
index 000000000000..3933ec0305f4
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/readarr.nix
@@ -0,0 +1,93 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.readarr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  options = {
+    services.readarr = {
+      enable = lib.mkEnableOption "Readarr, a Usenet/BitTorrent ebook downloader";
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/readarr/";
+        description = "The directory where Readarr stores its data files.";
+      };
+
+      package = lib.mkPackageOption pkgs "readarr" { };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for Readarr
+        '';
+      };
+
+      settings = servarr.mkServarrSettingsOptions "readarr" 8787;
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "readarr";
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "readarr";
+        description = ''
+          User account under which Readarr runs.
+        '';
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "readarr";
+        description = ''
+          Group under which Readarr runs.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-readarr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
+    systemd.services.readarr = {
+      description = "Readarr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = servarr.mkServarrSettingsEnvVars "READARR" cfg.settings;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = "${cfg.package}/bin/Readarr -nobrowser -data='${cfg.dataDir}'";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "readarr") {
+      readarr = {
+        description = "Readarr service";
+        home = cfg.dataDir;
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "readarr") {
+      readarr = { };
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/servarr/sonarr.nix b/nixos/modules/services/misc/servarr/sonarr.nix
new file mode 100644
index 000000000000..9918c9da28f5
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/sonarr.nix
@@ -0,0 +1,91 @@
+{
+  config,
+  pkgs,
+  lib,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.sonarr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  options = {
+    services.sonarr = {
+      enable = lib.mkEnableOption "Sonarr";
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/sonarr/.config/NzbDrone";
+        description = "The directory where Sonarr stores its data files.";
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for the Sonarr web interface
+        '';
+      };
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "sonarr";
+
+      settings = servarr.mkServarrSettingsOptions "sonarr" 8989;
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "sonarr";
+        description = "User account under which Sonaar runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "sonarr";
+        description = "Group under which Sonaar runs.";
+      };
+
+      package = lib.mkPackageOption pkgs "sonarr" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    systemd.services.sonarr = {
+      description = "Sonarr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = servarr.mkServarrSettingsEnvVars "SONARR" cfg.settings;
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = utils.escapeSystemdExecArgs [
+          (lib.getExe cfg.package)
+          "-nobrowser"
+          "-data=${cfg.dataDir}"
+        ];
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "sonarr") {
+      sonarr = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        uid = config.ids.uids.sonarr;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "sonarr") {
+      sonarr.gid = config.ids.gids.sonarr;
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/servarr/whisparr.nix b/nixos/modules/services/misc/servarr/whisparr.nix
new file mode 100644
index 000000000000..b686c8a76691
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/whisparr.nix
@@ -0,0 +1,82 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.whisparr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  options = {
+    services.whisparr = {
+      enable = lib.mkEnableOption "Whisparr";
+
+      package = lib.mkPackageOption pkgs "whisparr" { };
+
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/whisparr/.config/Whisparr";
+        description = "The directory where Whisparr stores its data files.";
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for the Whisparr web interface.";
+      };
+
+      settings = servarr.mkServarrSettingsOptions "whisparr" 6969;
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "whisparr";
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "whisparr";
+        description = "User account under which Whisparr runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "whisparr";
+        description = "Group under which Whisparr runs.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -" ];
+
+    systemd.services.whisparr = {
+      description = "Whisparr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = servarr.mkServarrSettingsEnvVars "WHISPARR" cfg.settings;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = "${lib.getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "whisparr") {
+      whisparr = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups.whisparr = lib.mkIf (cfg.group == "whisparr") { };
+  };
+}
diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
deleted file mode 100644
index bb79a63df0f8..000000000000
--- a/nixos/modules/services/misc/sonarr.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  utils,
-  ...
-}:
-let
-  cfg = config.services.sonarr;
-  servarr = import ./servarr/settings-options.nix { inherit lib pkgs; };
-in
-{
-  options = {
-    services.sonarr = {
-      enable = lib.mkEnableOption "Sonarr";
-
-      dataDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/sonarr/.config/NzbDrone";
-        description = "The directory where Sonarr stores its data files.";
-      };
-
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Open ports in the firewall for the Sonarr web interface
-        '';
-      };
-
-      environmentFiles = servarr.mkServarrEnvironmentFiles "sonarr";
-
-      settings = servarr.mkServarrSettingsOptions "sonarr" 8989;
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "sonarr";
-        description = "User account under which Sonaar runs.";
-      };
-
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = "sonarr";
-        description = "Group under which Sonaar runs.";
-      };
-
-      package = lib.mkPackageOption pkgs "sonarr" { };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"
-    ];
-
-    systemd.services.sonarr = {
-      description = "Sonarr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "SONARR" cfg.settings;
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = utils.escapeSystemdExecArgs [
-          (lib.getExe cfg.package)
-          "-nobrowser"
-          "-data=${cfg.dataDir}"
-        ];
-        Restart = "on-failure";
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
-
-    users.users = lib.mkIf (cfg.user == "sonarr") {
-      sonarr = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        uid = config.ids.uids.sonarr;
-      };
-    };
-
-    users.groups = lib.mkIf (cfg.group == "sonarr") {
-      sonarr.gid = config.ids.gids.sonarr;
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/whisparr.nix b/nixos/modules/services/misc/whisparr.nix
deleted file mode 100644
index 02db788fc3ae..000000000000
--- a/nixos/modules/services/misc/whisparr.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-
-let
-  cfg = config.services.whisparr;
-  servarr = import ./servarr/settings-options.nix { inherit lib pkgs; };
-in
-{
-  options = {
-    services.whisparr = {
-      enable = lib.mkEnableOption "Whisparr";
-
-      package = lib.mkPackageOption pkgs "whisparr" { };
-
-      dataDir = lib.mkOption {
-        type = lib.types.path;
-        default = "/var/lib/whisparr/.config/Whisparr";
-        description = "The directory where Whisparr stores its data files.";
-      };
-
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Open ports in the firewall for the Whisparr web interface.";
-      };
-
-      settings = servarr.mkServarrSettingsOptions "whisparr" 6969;
-
-      environmentFiles = servarr.mkServarrEnvironmentFiles "whisparr";
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "whisparr";
-        description = "User account under which Whisparr runs.";
-      };
-
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = "whisparr";
-        description = "Group under which Whisparr runs.";
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -" ];
-
-    systemd.services.whisparr = {
-      description = "Whisparr";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "WHISPARR" cfg.settings;
-
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        EnvironmentFile = cfg.environmentFiles;
-        ExecStart = "${lib.getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
-        Restart = "on-failure";
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.settings.server.port ];
-    };
-
-    users.users = lib.mkIf (cfg.user == "whisparr") {
-      whisparr = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        isSystemUser = true;
-      };
-    };
-
-    users.groups.whisparr = lib.mkIf (cfg.group == "whisparr") { };
-  };
-}
