From: "Finn Landweber" <finn@landweber.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/urlwatch: init module
Date: Mon, 07 Jul 2025 18:01:26 +0000
Message-ID: <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
In-Reply-To: <423275@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275/commits/99ab16481b236f0d2e4f82734a863c9297cfe680
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added systemd service for urlwatch.
---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/monitoring/urlwatch.nix  | 103 ++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/urlwatch.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50323f0dd888..2b9379b8fbd2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1052,6 +1052,7 @@
   ./services/monitoring/ups.nix
   ./services/monitoring/uptime-kuma.nix
   ./services/monitoring/uptime.nix
+  ./services/monitoring/urlwatch.nix
   ./services/monitoring/vlagent.nix
   ./services/monitoring/vmagent.nix
   ./services/monitoring/vmalert.nix
diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
new file mode 100644
index 000000000000..ea726026cae8
--- /dev/null
+++ b/nixos/modules/services/monitoring/urlwatch.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.urlwatch;
+  format = pkgs.formats.yaml { };
+  configurationFile = format.generate "urlwatch.yaml" cfg.configuration;
+  generateJobString = job: builtins.readFile (format.generate "jobfile" job);
+  urlsFile = pkgs.writeText "urls.yaml" (lib.concatMapStringsSep "---\n" generateJobString cfg.jobs);
+in
+{
+  options.services.urlwatch = {
+    enable = lib.mkEnableOption "url monitoring service";
+
+    package = lib.mkPackageOption pkgs "urlwatch" { };
+
+    configuration = lib.mkOption {
+      description = ''
+        See <https://urlwatch.readthedocs.io/en/latest/configuration.html> for all configuration options.
+      '';
+      default = { };
+      example = lib.literalExpression ''
+        {
+          display = {
+            new = false;
+            error = true;
+          };
+        }
+      '';
+      type = format.type;
+    };
+
+    jobs = lib.mkOption {
+      description = ''
+        See <https://urlwatch.readthedocs.io/en/latest/jobs.html> for all configuration options.
+      '';
+      example = lib.literalExpression ''
+        [
+          {
+            name = nixos;
+            url = https://nixos.org;
+          }
+        ]
+      '';
+      type = lib.types.listOf format.type;
+    };
+
+    startAt = lib.mkOption {
+      description = ''
+        Specifies how often to poll for changes.
+        See {manpage}`systemd.time(7)`
+      '';
+      default = "*:0/30";
+      example = "Sun 14:00:00";
+      type = lib.types.str;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.urlwatch = {
+      description = "urlwatch - monitors webpages for you";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = [ cfg.package ];
+      serviceConfig = {
+        Type = "oneshot";
+        DynamicUser = true;
+        StateDirectory = "urlwatch";
+        StateDirectoryMode = "0700";
+
+        # hardening
+        ProtectSystem = "full";
+        ProtectHome = true;
+        PrivateTmp = "disconnected";
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectProc = "ptraceable";
+        LockPersonality = true;
+        RestrictRealtime = true;
+        ProtectClock = true;
+        MemoryDenyWriteExecute = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_NETLINK AF_UNIX";
+        SocketBindDeny = "any";
+        CapabilityBoundingSet = "~CAP_BLOCK_SUSPEND CAP_BPF CAP_CHOWN CAP_MKNOD CAP_NET_RAW CAP_PERFMON CAP_SYS_BOOT CAP_SYS_CHROOT CAP_SYS_MODULE CAP_SYS_NICE CAP_SYS_PACCT CAP_SYS_PTRACE CAP_SYS_TIME CAP_SYSLOG CAP_WAKE_ALARM";
+        SystemCallFilter = "~@aio:EPERM @chown:EPERM @clock:EPERM @cpu-emulation:EPERM @debug:EPERM @ipc:EPERM @keyring:EPERM @memlock:EPERM @module:EPERM @mount:EPERM @obsolete:EPERM @pkey:EPERM @privileged:EPERM @raw-io:EPERM @reboot:EPERM @resources:EPERM @sandbox:EPERM @setuid:EPERM @swap:EPERM @timer:EPERM";
+      };
+      startAt = cfg.startAt;
+      script = ''
+        ${lib.getExe cfg.package} --urls ${urlsFile} --config ${configurationFile} --cache $STATE_DIRECTORY/cache
+      '';
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.flandweber ];
+}
