From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/aide: init module
Date: Thu, 23 Nov 2023 05:50:57 +0000
Message-ID: <269375.patch.cdc64bb9174d@nixpkgs.nixlore.dev>
In-Reply-To: <269375@nixpkgs.nixlore.dev>
References: <269375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269375/commits/cdc64bb9174dec47500436e240a46c0bc19fc95e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/security/aide.nix | 145 +++++++++++++++++++++++
 2 files changed, 146 insertions(+)
 create mode 100644 nixos/modules/services/security/aide.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cafde7f9efdf..57ceb91360b6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1155,6 +1155,7 @@
   ./services/search/qdrant.nix
   ./services/search/typesense.nix
   ./services/security/aesmd.nix
+  ./services/security/aide.nix
   ./services/security/authelia.nix
   ./services/security/certmgr.nix
   ./services/security/cfssl.nix
diff --git a/nixos/modules/services/security/aide.nix b/nixos/modules/services/security/aide.nix
new file mode 100644
index 000000000000..6a9316c6505e
--- /dev/null
+++ b/nixos/modules/services/security/aide.nix
@@ -0,0 +1,145 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.aide;
+  configFile = pkgs.writeText "aide.conf" ''
+    # The location of the database
+    database=${cfg.database_url}
+
+    # The location of the log file
+    log_file=/var/log/aide/aide.log
+
+    # Directories to be checked
+    ${lib.concatStringsSep "\n" (map (dir: ''
+    ${dir} NORMAL
+    '')
+    cfg.directories)}
+
+    # Files to be checked
+    ${lib.concatStringsSep "\n" (map (file: ''
+    ${file} NORMAL
+    '')
+    cfg.files)}
+  '';
+in
+{
+  options = {
+    services.aide = {
+      enable = mkEnableOption (lib.mdDoc "AIDE file integrity checker");
+
+      interval = mkOption {
+        type = types.str;
+        default = "*-*-* 04:00:00";
+        description = lib.mdDoc ''
+          How often aide is invoked. See systemd.time(7) for more
+          information about the format.
+        '';
+      };
+
+      database_url = mkOption {
+        type = types.str;
+        description = mdDoc "Database URL.";
+        default = "file:/var/lib/aide/aide.db";
+        example = "file:/var/lib/aide/aide.db";
+      };
+
+      directories = mkOption {
+        type = with types; listOf str;
+        description = lib.mdDoc ''
+          list of directories to be checked by aide
+        '';
+        default = [
+          "/etc"
+          "/bin"
+          "/sbin"
+          "/usr"
+          "/var"
+          "/home"
+          "/opt"
+        ];
+      };
+
+      files = mkOption {
+        type = with types; listOf str;
+        description = lib.mdDoc ''
+          list of files to be checked by aide
+        '';
+        default = [
+          "/etc/passwd"
+          "/etc/shadow"
+          "/etc/group"
+          "/etc/gshadow"
+          "/etc/hosts"
+          "/etc/hostname"
+          "/etc/resolv.conf"
+          "/etc/fstab"
+          "/etc/inittab"
+          "/etc/init.d"
+          "/etc/rc.local"
+          "/etc/crontab"
+          "/etc/cron.d"
+          "/etc/cron.daily"
+          "/etc/cron.weekly"
+          "/etc/cron.monthly"
+          "/etc/ssh/sshd_config"
+          "/etc/ssh/ssh_config"
+          "/etc/ssh/ssh_host_rsa_key"
+          "/etc/ssh/ssh_host_dsa_key"
+          "/etc/ssh/ssh_host_ecdsa_key"
+        ];
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.aide ];
+
+    systemd.services.aide-init = {
+      wantedBy = [ "multi-user.target" ];
+      # if the sqlite file can be found assume the database has already been initialised
+      script = ''
+        db_url="${cfg.database_url}"
+        db_path="''${db_url#file:}"
+        if [ ! -f "$db_path" ]; then
+          ${pkgs.aide}/bin/aide --config=${configFile} --init
+        fi
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        StateDirectory = "aide";
+        LogsDirectory = "aide";
+        PrivateTmp = "yes";
+        PrivateDevices = "yes";
+        DynamicUser = true;
+        ReadOnlyPaths = cfg.directories ++ cfg.files;
+      };
+    };
+
+    systemd.timers.aide = {
+      description = "Timer for AIDE file integrity checker";
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnCalendar = cfg.interval;
+        Unit = "aide.service";
+      };
+    };
+
+    systemd.services.aide = {
+      description = "Advanced Intrusion Detection Environment file integrity checker";
+      after = [ "aide-init.service" ];
+      restartTriggers = [ configFile ];
+
+      serviceConfig = {
+        ExecStart = "${pkgs.aide}/bin/aide --config=${configFile} --check";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        DynamicUser = true;
+        StateDirectory = "aide";
+        LogsDirectory = "aide";
+        PrivateTmp = "yes";
+        PrivateDevices = "yes";
+        PrivateNetwork = "yes";
+        ReadOnlyPaths = cfg.directories ++ cfg.files;
+      };
+    };
+  };
+}
