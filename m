From: "Luis David Licea Torres" <luislicea@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/localsend: init module
Date: Sun, 12 May 2024 22:17:56 +0000
Message-ID: <311189.patch.f5443063a2a8@nixpkgs.nixlore.dev>
In-Reply-To: <311189@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189/commits/f5443063a2a836637f75d1cedc45354ba705db86
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/localsend.nix | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/localsend.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 25c48fa93a01..9194698d6ace 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -226,6 +226,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
+  ./programs/localsend.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
new file mode 100644
index 000000000000..5ad61a429479
--- /dev/null
+++ b/nixos/modules/programs/localsend.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.localsend;
+  firewallPort = 53317;
+in
+{
+  options.programs.localsend = {
+    enable = lib.mkEnableOption "localsend, an open source cross-platform alternative to AirDrop";
+
+    openFirewall = lib.mkEnableOption "opening the firewall port ${toString firewallPort} for receiving files" // {
+      default = true;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.localsend ];
+    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ firewallPort ];
+  };
+}
