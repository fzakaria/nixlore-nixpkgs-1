From: =?utf-8?q?=C5=81ukasz_Niemier?= <lukasz@niemier.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 00:03:59 +0000
Message-ID: <288418.patch.3011b7708b26@nixpkgs.nixlore.dev>
In-Reply-To: <288418@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418/commits/3011b7708b26cf6f0dc1042e92d5485b94c49737
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module adds `systemd.services.<name>.harden` set of options that
helps with setting basic systemd units hardening. That should help with
making more services hardened and responding with better security
analysis grade without too much repetition. Most of the set values are
marked with `mkDefault` to allow explicit opt-out for options that
aren't needed without resolving to `mkForce` or similar.
---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/security/systemd-harden.nix | 114 ++++++++++++++++++++++
 2 files changed, 115 insertions(+)
 create mode 100644 nixos/modules/security/systemd-harden.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ec022713e12e..6df5d765ae06 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -324,6 +324,7 @@
   ./security/sudo.nix
   ./security/sudo-rs.nix
   ./security/systemd-confinement.nix
+  ./security/systemd-harden.nix
   ./security/tpm2.nix
   ./security/wrappers/default.nix
   ./services/admin/meshcentral.nix
diff --git a/nixos/modules/security/systemd-harden.nix b/nixos/modules/security/systemd-harden.nix
new file mode 100644
index 000000000000..13163b4fb958
--- /dev/null
+++ b/nixos/modules/security/systemd-harden.nix
@@ -0,0 +1,114 @@
+{config, lib, ...}: let
+  inherit (lib) types;
+in {
+  options.systemd.services = lib.mkOption {
+    type = types.attrsOf (types.submodule ({
+      name,
+      config,
+      ...
+    }: {
+      options.harden = {
+        enable = lib.mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Basic restrictions for systemd services
+          '';
+        };
+
+        execOnlyNix = lib.mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Mark whole system as non-executable with exception for `/nix/store`.
+          '';
+        };
+
+        protectKernel = lib.mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Protect kernel internals from being reachable by the service.
+          '';
+        };
+
+        proc = lib.mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Restrict view into `/proc` to only allow access for limited subset.
+          '';
+        };
+
+        onlyLocalhost = lib.mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Allow listening sockets only on localhost.
+          '';
+        };
+
+        ipSockets = lib.mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+          Allow using AF_INET and AF_INET6
+          '';
+        };
+      };
+      config.serviceConfig = let
+        cfg = config.harden;
+        inherit (lib) mkDefault;
+      in
+        lib.optionalAttrs cfg.enable ({
+          NoNewPrivileges = mkDefault true;
+          LockPersonality = mkDefault true;
+          RemoveIPC = mkDefault true;
+
+          MemoryDenyWriteExecute = mkDefault true;
+
+          CapabilityBoundingSet = mkDefault [ "" ];
+
+          RestrictNamespaces = mkDefault true;
+          RestrictRealtime = mkDefault true;
+          RestrictSUIDSGID = mkDefault true;
+
+          ProtectHome = mkDefault true;
+          ProtectClock = mkDefault true;
+          ProtectControlGroups = mkDefault true;
+
+          RestrictAddressFamilies = mkDefault (
+            [ "AF_UNIX" ] ++ lib.optionals cfg.ipSockets [ "AF_INET" "AF_INET6" ]
+          );
+
+          PrivateDevices = mkDefault true;
+          PrivateTmp = mkDefault true;
+          PrivateMounts = mkDefault true;
+          PrivateUsers = mkDefault true;
+
+          # By default it does nothing as everything is allowed unless we use
+          # `NoExecPaths`. So this is good default.
+          ExecPaths = mkDefault [ "/nix/store" ];
+
+          ProtectKernelLogs = cfg.protectKernel;
+          ProtectKernelModules = cfg.protectKernel;
+          ProtectKernelTunables = cfg.protectKernel;
+
+          SystemCallFilter = mkDefault [ "@system-service" ];
+          SystemCallArchitectures = [ "native" ];
+          SystemCallErrorNumber = mkDefault "EPERM";
+        }
+        // (lib.optionalAttrs cfg.execOnlyNix {
+          NoExecPaths = [ "/" ];
+        })
+        // (lib.optionalAttrs config.harden.proc {
+          ProtectProc = mkDefault "invisible";
+          ProcSubset = "pid";
+        })
+        // (lib.optionalAttrs config.harden.onlyLocalhost {
+          IPAddressAllow = [ "localhost" ];
+          IPAddressDeny = [ "any" ];
+        }));
+    }));
+  };
+}
