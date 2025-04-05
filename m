From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/selinux: init
Date: Sat, 05 Apr 2025 01:35:30 +0000
Message-ID: <396177.patch.394ec3e8b8a6@nixpkgs.nixlore.dev>
In-Reply-To: <396177@nixpkgs.nixlore.dev>
References: <396177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396177/commits/394ec3e8b8a6415f28190d3a4fca717ab77a4ce5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |   1 +
 nixos/modules/security/selinux.nix | 117 +++++++++++++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 nixos/modules/security/selinux.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 18ea2359c5bc..9c9c23336677 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -391,6 +391,7 @@
   ./security/polkit.nix
   ./security/rngd.nix
   ./security/rtkit.nix
+  ./security/selinux.nix
   ./security/soteria.nix
   ./security/sudo-rs.nix
   ./security/sudo.nix
diff --git a/nixos/modules/security/selinux.nix b/nixos/modules/security/selinux.nix
new file mode 100644
index 000000000000..515914b045aa
--- /dev/null
+++ b/nixos/modules/security/selinux.nix
@@ -0,0 +1,117 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.security.selinux;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    RossComputerGuy
+  ];
+
+  options.security.selinux = {
+    enable = lib.mkEnableOption "SELinux";
+    policy = lib.mkOption {
+      type = lib.types.path;
+      description = "The path to the SELinux policy";
+      defaultText = lib.literalExpression ''"''${pkgs.selinux-refpolicy.override { inherit (config.security.selinux) policyVersion; }}/share/selinux/refpolicy"'';
+      default = "${
+        pkgs.selinux-refpolicy.override {
+          inherit (config.security.selinux) policyVersion;
+        }
+      }/share/selinux/refpolicy";
+    };
+    policyVersion = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
+      description = "The version of the SELinux policy";
+      default = null;
+    };
+    type = lib.mkOption {
+      type = lib.types.str;
+      description = "The SELinux policy type to load";
+      default = "refpolicy";
+    };
+    mode = lib.mkOption {
+      type = lib.types.enum [
+        "enforcing"
+        "permissive"
+        "disabled"
+      ];
+      description = "The enforcement mode";
+      default = "permissive";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.kernelPatches = [
+      {
+        name = "selinux";
+        extraStructuredConfig = with lib.kernel; {
+          SECURITY_SELINUX = yes;
+        };
+        patch = null;
+      }
+    ];
+
+    security.lsm = [ "selinux" ];
+
+    system.activationScripts.selinux = {
+      deps = [ "etc" ];
+      text = ''
+        install -d -m0755 /var/lib/selinux
+        cmd="${lib.getExe' pkgs.policycoreutils "semodule"} -s ${lib.escapeShellArg cfg.type} -i ${lib.escapeShellArg cfg.policy}/*.pp"
+        skipSELinuxActivation=0
+
+        if [ -f /var/lib/selinux/activate-check ]; then
+          if [ "$(cat /var/lib/selinux/activate-check)" == "$cmd" ]; then
+            skipSELinuxActivation=1
+          fi
+        fi
+
+        if [ $skipSELinuxActivation -eq 0 ]; then
+          eval "$cmd"
+          echo "$cmd" >/var/lib/selinux/activate-check
+        fi
+      '';
+    };
+
+    systemd.package = pkgs.systemd.override {
+      withSelinux = true;
+    };
+
+    environment = {
+      etc."selinux/config".text = ''
+        SELINUX=${cfg.mode}
+        SELINUXTYPE=${cfg.type}
+      '';
+      etc."selinux/semanage.conf".text =
+        lib.optionalString (cfg.policyVersion != null) ''
+          policy-version = ${toString cfg.policyVersion}
+        ''
+        + ''
+          compiler-directory = ${pkgs.policycoreutils}/libexec/selinux/hll
+
+          [load_policy]
+          path = ${lib.getExe' pkgs.policycoreutils "load_policy"}
+          [end]
+
+          [setfiles]
+          path = ${lib.getExe' pkgs.policycoreutils "setfiles"}
+          args = -q -c $@ $<
+          [end]
+
+          [sefcontext_compile]
+          path = ${lib.getExe' pkgs.libselinux "sefcontext_compile"}
+          args = -r $@
+          [end]
+        '';
+      systemPackages = with pkgs; [
+        libselinux
+        policycoreutils
+      ];
+    };
+  };
+}
