From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.services.actkbd.brightness: init module
Date: Sun, 19 Jan 2025 13:14:28 +0000
Message-ID: <375049.patch.5b7dd212be47@nixpkgs.nixlore.dev>
In-Reply-To: <375049@nixpkgs.nixlore.dev>
References: <375049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375049/commits/5b7dd212be47f97d643db67433c51b2b7544944a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/hardware/actkbd-brightness.nix   | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 nixos/modules/services/hardware/actkbd-brightness.nix

diff --git a/nixos/modules/services/hardware/actkbd-brightness.nix b/nixos/modules/services/hardware/actkbd-brightness.nix
new file mode 100644
index 000000000000..ec0ce323a73d
--- /dev/null
+++ b/nixos/modules/services/hardware/actkbd-brightness.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.actkbd.brightness;
+
+  inherit (lib)
+    concatStringsSep
+    getExe
+    mkEnableOption
+    mkOption
+    singleton
+    types
+    ;
+
+  actkbdConfig = pkgs.writeText "actkbd-brightness.conf" ''
+    224:key,rep:exec:${cfg.upCommand}
+    225:key,rep:exec:${cfg.downCommand}
+  '';
+in
+{
+  options.services.actkbd.brightness = {
+    enable = mkEnableOption ''
+      a hardened systemd unit to for global brightness control hotkeys with actkbd.
+      This hardening is specifically tailored to only allow the controlling of brightness, to minimize the attack surface, since actkbd is a service that runs run arbitrary (configured) commands.
+      So far it has only been tested on one system, so if it doesn't work for you, please open an issue.
+    '';
+    upCommand = mkOption {
+      type = types.str;
+      description = ''
+        Command to increase the brightness.
+        Use the full path, to the binary in the store since the unit won't have access to PATH.
+      '';
+      default = "${getExe pkgs.brightnessctl} set +5%";
+    };
+    downCommand = lib.mkOption {
+      type = types.str;
+      description = ''
+        Command to increase the brightness.
+        Use the full path, to the binary in the store since the unit won't have access to PATH.
+      '';
+      default = "${getExe pkgs.brightnessctl} set 5%-";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = singleton (
+      pkgs.writeTextFile {
+        name = "actkbd-brightness-udev-rules";
+        destination = "/etc/udev/rules.d/61-actkbd-brightness.rules";
+        text = concatStringsSep ", " [
+          ''ACTION=="add"''
+          ''KERNEL=="event[0-9]*"''
+          ''SUBSYSTEM=="input"''
+          ''ENV{ID_INPUT_KEY}=="1"''
+          ''ENV{ID_PATH}=="acpi-LNXVIDEO:[0-9]*"''
+          ''TAG+="systemd"''
+          ''ENV{SYSTEMD_WANTS}+="actkbd-brightness@$env{DEVNAME}.service"''
+        ];
+      }
+    );
+
+    systemd.services."actkbd-brightness@" = {
+      restartIfChanged = true;
+      unitConfig = {
+        Description = "actkbd on %I for brightness control";
+        ConditionPathExists = "%I";
+      };
+
+      serviceConfig = {
+        Type = "forking";
+        ExecStart = "${lib.getExe pkgs.actkbd} -D -c ${actkbdConfig} -d %I";
+
+        # hardening
+
+        # allow access to event device
+        DeviceAllow = [ "%I" ];
+        DevicePolicy = "closed";
+
+        CapabilityBoundingSet = "";
+        IPAddressDeny = "any";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = "none";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SocketBindDeny = "any";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "~@aio:EPERM @chown:EPERM @clock:EPERM @cpu-emulation:EPERM @debug:EPERM @io-event:EPERM @keyring:EPERM @memlock:EPERM @module:EPERM @mount:EPERM @network-io:EPERM @obsolete:EPERM @pkey:EPERM @privileged:EPERM @raw-io:EPERM @reboot:EPERM @resources:EPERM @sandbox:EPERM @setuid:EPERM @swap:EPERM @sync:EPERM @timer:EPERM";
+        UMask = "0077";
+
+        # -> 1.2 OK
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ quantenzitrone ];
+}
