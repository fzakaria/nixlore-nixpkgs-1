From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale-cert: init
Date: Wed, 09 Oct 2024 19:21:46 +0000
Message-ID: <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
In-Reply-To: <347579@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579/commits/c90fe8052d3c5421832b11923b1c96189de0083e
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/tailscale-cert.nix    | 163 ++++++++++++++++++
 3 files changed, 166 insertions(+)
 create mode 100644 nixos/modules/services/networking/tailscale-cert.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 43ab8278329a..328988eb515a 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -181,6 +181,8 @@
 
 - [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd).
 
+- [Tailscale cert](https://tailscale.com/blog/tls-certs), which runs `tailscale cert` as a systemd timer/service, with optional Nginx integration.
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - The `sound` options have been removed or renamed, as they had a lot of unintended side effects. See [below](#sec-release-24.11-migration-sound) for details.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c86a571cc0c0..f5d6dc4deb1f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1232,6 +1232,7 @@
   ./services/networking/tailscale.nix
   ./services/networking/tailscale-auth.nix
   ./services/networking/tailscale-derper.nix
+  ./services/networking/tailscale-cert.nix
   ./services/networking/tayga.nix
   ./services/networking/tcpcrypt.nix
   ./services/networking/teamspeak3.nix
diff --git a/nixos/modules/services/networking/tailscale-cert.nix b/nixos/modules/services/networking/tailscale-cert.nix
new file mode 100644
index 000000000000..d3f7c63c71aa
--- /dev/null
+++ b/nixos/modules/services/networking/tailscale-cert.nix
@@ -0,0 +1,163 @@
+{
+  config,
+  options,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.tailscale-cert;
+  opt = options.services.tailscale-cert;
+in
+{
+  options.services.tailscale-cert = {
+    enable = lib.mkEnableOption "the Tailscale cert service";
+
+    package = lib.mkPackageOption pkgs "tailscale" { };
+
+    domain = lib.mkOption {
+      type = lib.types.str;
+      description = "Tailnet domain for which to request the certificate";
+      example = "monitoring.tailnet0123.ts.net";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "tailscale-cert";
+      description = ''
+        Directory name under `/var/lib/` where to store certificates and keys.
+      '';
+    };
+
+    certFile = lib.mkOption {
+      type = lib.types.str;
+      default = "${cfg.domain}.crt";
+      defaultText = lib.literalExpression ''
+        "''${config.${opt.domain}}.crt"
+      '';
+
+      description = "File name for cert under {var}`services.tailscale-cert.dataDir`";
+    };
+
+    keyFile = lib.mkOption {
+      type = lib.types.str;
+      default = "${cfg.domain}.key";
+      defaultText = lib.literalExpression ''
+        "''${config.${opt.domain}}.crt"
+      '';
+      description = "File name for key file under {var}`services.tailscale-cert.dataDir`";
+    };
+
+    minValidity = lib.mkOption {
+      type = with lib.types; nullOr str;
+      default = null;
+      example = "90d";
+      description = "Ensure the certificate is valid for at least this duration. The output certificate is never expired if this option is `null` or 0, but the lifetime may vary. The maximum allowed min-validity depends on the CA";
+    };
+
+    frequency = lib.mkOption {
+      type = lib.types.str;
+      default = "monthly";
+      description = "How often to run the `tailscale cert` command. See {manpage}`systemd.time(7)` for the syntax.";
+    };
+
+    configureNginx = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to configure the Nginx virtual host matching {var}`services.tailscale-cert.domain` with the Tailscale certificate and key";
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        systemd.services.tailscale-cert = {
+          description = "Tailscale cert service";
+          requires = [ "network-online.target" ];
+          after = [ "network-online.target" ];
+          serviceConfig = {
+            Type = "oneshot";
+
+            StateDirectory = cfg.dataDir;
+            ProtectHome = true;
+            PrivateTmp = true;
+            PrivateDevices = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            RestrictAddressFamilies = [
+              "AF_UNIX"
+              "AF_INET"
+              "AF_INET6"
+            ];
+            RestrictNamespaces = true;
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            RemoveIPC = true;
+            PrivateMounts = true;
+            ProtectSystem = "strict";
+            SystemCallFilter = [ "@system-service" ];
+            NoNewPrivileges = true;
+
+            ExecStart = toString [
+              "${lib.getExe cfg.package} cert"
+              "--cert-file /var/lib/${cfg.dataDir}/${cfg.certFile}"
+              "--key-file /var/lib/${cfg.dataDir}/${cfg.keyFile}"
+              (lib.optionalString (cfg.minValidity != null) "--min-validity ${cfg.minValidity}")
+              cfg.domain
+            ];
+          };
+        };
+
+        systemd.timers.tailscale-cert = {
+          description = "Fetch HTTPS certificates with `tailscale cert`";
+          wantedBy = [ "timers.target" ];
+          timerConfig = {
+            Unit = "tailscale-cert.service";
+            # Ensure timer starts when first activated
+            OnActiveSec = 0;
+            # Ensure timer runs at regular intervals
+            OnCalendar = cfg.frequency;
+          };
+        };
+      }
+      (lib.mkIf cfg.configureNginx (
+        let
+          certFile = "/var/lib/${cfg.dataDir}/${cfg.certFile}";
+          keyFile = "/var/lib/${cfg.dataDir}/${cfg.keyFile}";
+          nginxUser = config.services.nginx.user;
+          nginxGroup = config.services.nginx.group;
+        in
+        {
+          services.nginx = {
+            enable = lib.mkDefault true;
+
+            virtualHosts."${cfg.domain}" = {
+              sslCertificate = certFile;
+              sslCertificateKey = keyFile;
+            };
+          };
+          systemd.services.nginx.serviceConfig.ReadOnlyPaths = [
+            certFile
+            keyFile
+          ];
+          systemd.services.tailscale-cert = {
+            requiredBy = [ "nginx.service" ];
+            before = [ "nginx.service" ];
+            serviceConfig.ExecStartPost = ''
+              ${pkgs.coreutils}/bin/chown ${nginxUser}:${nginxGroup} ${certFile} ${keyFile}
+            '';
+          };
+        }
+      ))
+    ]
+  );
+
+  meta.maintainers = [ lib.maintainers.asymmetric ];
+}
