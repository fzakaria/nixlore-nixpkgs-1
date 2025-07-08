From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/security: Add module for run0
Date: Tue, 08 Jul 2025 22:29:59 +0000
Message-ID: <423642.patch.a8fc3bbe4d47@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642/commits/a8fc3bbe4d47b6f699d636cdfa640f2f31dba685
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/run0.nix | 71 +++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 nixos/modules/security/run0.nix

diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
new file mode 100644
index 000000000000..0e39200aa90f
--- /dev/null
+++ b/nixos/modules/security/run0.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+  ...
+}:
+let
+
+  cfg = config.security.run0;
+  run0-wrapper = pkgs.writeShellScriptBin "run0" ''
+    #!${pkgs.bash}/bin/bash
+    exec -a run0 ${pkgs.systemd}/bin/systemd-run "$@"
+  '';
+
+in
+
+{
+
+  ###### interface
+
+  options.security.run0 = {
+
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to enable the {command}`run0` command, a non-setuid
+        sudo alternative from systemd.
+      '';
+    };
+
+    pamCfg = lib.mkOption {
+      type = options.security.pam.services.type;
+      default = {};
+      description = ''
+        Extra settings to add to systemd-run0 pam service.
+      '';
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.security.polkit.enable;
+        message = ''
+                The `run0` program needs polkit for authorization.
+        '';
+      }
+    ];
+
+    security.wrappers.run0 = {
+        owner = "root";
+        group = "root";
+        permissions = "a+x";
+        setuid = false;
+        setgid = false;
+        source = "${run0-wrapper}/bin/run0";
+    };
+
+
+
+    security.pam.services.run0 = cfg.pamCfg;
+
+  };
+
+}
