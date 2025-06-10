From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/restrict-suid-sgid: init
Date: Tue, 10 Jun 2025 13:38:08 +0000
Message-ID: <415579.patch.f08a89fba40a@nixpkgs.nixlore.dev>
In-Reply-To: <415579@nixpkgs.nixlore.dev>
References: <415579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415579/commits/f08a89fba40a1bd1b1a42317ab1172274a4f9deb
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `security.restrict-suid-sgid` module can be used to enforce
`RestrictSUIDSGID` for all services on a system. Usually, a NixOS system
only requires the wrapper setup service as well as the tmpfile setup
services to set suid/sgid bit on files. Restricting this by default
globally can not yet be done in `system.conf` [1], so a global drop-in
and specialized drop-ins at higher priority is the best way to achieve this.

[1] https://github.com/systemd/systemd/issues/37602
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/security/restrict-suid-sgid.nix | 59 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/security/restrict-suid-sgid.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34419e33f3f3..51e7240f4ef2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -389,6 +389,7 @@
   ./security/pam_mount.nix
   ./security/please.nix
   ./security/polkit.nix
+  ./security/restrict-suid-sgid.nix
   ./security/rngd.nix
   ./security/rtkit.nix
   ./security/soteria.nix
diff --git a/nixos/modules/security/restrict-suid-sgid.nix b/nixos/modules/security/restrict-suid-sgid.nix
new file mode 100644
index 000000000000..ee3b9f02a42a
--- /dev/null
+++ b/nixos/modules/security/restrict-suid-sgid.nix
@@ -0,0 +1,59 @@
+{ lib, config, ... }:
+let
+  cfg = config.security.restrict-suid-sgid;
+in
+{
+  meta.maintainers = with lib.maintainers; [ grimmauld ];
+
+  options.security.restrict-suid-sgid = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        When enabled, it will be disallowed by default for
+        services to create SUID/SGID files. Some services
+        might need an explicit exception to work correctly.
+      '';
+    };
+
+    allowedServices = lib.mkOption {
+      type = lib.types.listOf lib.types.nonEmptyStr;
+      default = [
+        "suid-sgid-wrappers"
+        "systemd-tmpfiles-setup"
+        "systemd-tmpfiles-resetup"
+      ];
+      description = ''
+        List of services to be allowed to create SUID/SGID files.
+        On a normal nixos system, `suid-sgid-wrappers` is required
+        to create suid files for e.g. sudo and fuse to work correctly,
+        while `systemd-tmpfiles-setup` and `systemd-tmpfiles-resetup`
+        is being used by systemd internally to fix file permissions.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # needs to be a drop-in to take effect on *all* systemd units, not just those created by nix
+    # Better would be to set `RestrictSUIDSGID` in system.conf, but this is not yet supported.
+    # See also: https://github.com/systemd/systemd/issues/37602
+    systemd.units =
+      {
+        "service.d/10-restrict-suid-sgid.conf".text = ''
+          [Service]
+          RestrictSUIDSGID=yes
+        '';
+      }
+      // (lib.listToAttrs (
+        map (
+          n:
+          lib.nameValuePair "${n}.service.d/20-unrestrict-suid-sgid.conf" {
+            text = ''
+              [Service]
+              RestrictSUIDSGID=no
+            '';
+          }
+        ) cfg.allowedServices
+      ));
+  };
+}
