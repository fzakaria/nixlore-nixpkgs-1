From: "Fernando Ayats" <ayatsfer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/guix: init module
Date: Mon, 30 Oct 2023 09:43:57 +0000
Message-ID: <264323.patch.63955fb36bd0@nixpkgs.nixlore.dev>
In-Reply-To: <264323@nixpkgs.nixlore.dev>
References: <264323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264323/commits/63955fb36bd0817f9641f9d42d2d89aa419eaa8e
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 configuration.nix                             | 34 +++++++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/system/guix-daemon.nix | 72 +++++++++++++++++++
 3 files changed, 107 insertions(+)
 create mode 100644 configuration.nix
 create mode 100644 nixos/modules/services/system/guix-daemon.nix

diff --git a/configuration.nix b/configuration.nix
new file mode 100644
index 000000000000..0581f5f28072
--- /dev/null
+++ b/configuration.nix
@@ -0,0 +1,34 @@
+# nix build -I nixos-config=$PWD/configuration.nix -I nixpkgs=$PWD --file ./nixos vm
+{
+  config,
+  pkgs,
+  modulesPath,
+  ...
+}: {
+  guix = {
+    enable = true;
+    maxJobs = 4;
+  };
+
+  users.users.alice = {
+    isNormalUser = true;
+    extraGroups = ["wheel" "systemd-journal"];
+    initialPassword = "alice";
+  };
+
+  security.sudo.wheelNeedsPassword = false;
+
+  virtualisation.vmVariant = {
+    virtualisation = {
+      graphics = false;
+      cores = 4;
+      memorySize = 4098;
+      diskSize = 1024 * 10;
+    };
+  };
+
+  services.getty.autologinUser = "alice";
+
+  documentation.enable = false;
+  system.stateVersion = "23.05";
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bfac651f5a81..060a18fa4044 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1197,6 +1197,7 @@
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
   ./services/system/earlyoom.nix
+  ./services/system/guix-daemon.nix
   ./services/system/kerberos/default.nix
   ./services/system/localtimed.nix
   ./services/system/nix-daemon.nix
diff --git a/nixos/modules/services/system/guix-daemon.nix b/nixos/modules/services/system/guix-daemon.nix
new file mode 100644
index 000000000000..34167a69aed2
--- /dev/null
+++ b/nixos/modules/services/system/guix-daemon.nix
@@ -0,0 +1,72 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}: let
+  cfg = config.guix;
+in {
+  options = with lib; {
+    guix = {
+      enable = mkEnableOption "guix";
+
+      package = mkOption {
+        type = with types; package;
+        default = pkgs.guix;
+        defaultText = literalExpression "pkgs.guix";
+        description = mdDoc ''
+          This option specifies the Guix package to be used in the system.
+        '';
+      };
+
+      substituteUrls = mkOption {
+        type = with types; listOf str;
+        default = [
+          "https://ci.guix.gnu.org"
+          "https://bordeaux.guix.gnu.org"
+        ];
+        description = mdDoc ''
+          List of urls to be used as substituters.
+        '';
+      };
+
+      cores = mkOption {
+        type = with types; int;
+        default = 0;
+        description = mdDoc ''
+          Number of CPU cores to build each derivation, 0 means as many as available.
+        '';
+      };
+
+      maxJobs = mkOption {
+        type = with types; int;
+        default = 1;
+        description = mdDoc ''
+          Allow at most n build jobs in parallel. The default value is 1. Setting it to 0 means that no builds will be performed locally; instead, the daemon will offload builds (see Using the Offload Facility), or simply fail.
+        '';
+      };
+
+      extraArgs = mkOption {
+        type = with types; listOf (coercedTo anything (x: "${x}") str);
+        default = [];
+        description = mdDoc ''
+          Extra flags passed to guix-daemon. Inteded for flags that don't have a setting equivalent.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [cfg.package];
+
+    systemd.services.guix-daemon = {
+      path = [cfg.package];
+      script = ''
+        ${cfg.package}/bin/guix-daemon \
+          --build-users-group=nixbld \
+          --substitute-urls='${lib.escapeShellArgs cfg.substituteUrls}'
+      '';
+      wantedBy = ["multi-user.target"];
+    };
+  };
+}
