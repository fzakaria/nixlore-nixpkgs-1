From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/flashprog: Introduce flashprog module
Date: Mon, 17 Feb 2025 22:47:12 +0000
Message-ID: <382965.patch.3c3032ca562b@nixpkgs.nixlore.dev>
In-Reply-To: <382965@nixpkgs.nixlore.dev>
References: <382965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382965/commits/3c3032ca562b40819974b46b36681835bc0c0bc8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce the flashprog module. By enabling, its udev rules are applied
in addition to installing the package.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/flashprog.nix | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/programs/flashprog.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a07a08dbdd7c..4095e4c80cba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -199,6 +199,7 @@
   ./programs/firefox.nix
   ./programs/firejail.nix
   ./programs/fish.nix
+  ./programs/flashprog.nix
   ./programs/flashrom.nix
   ./programs/flexoptix-app.nix
   ./programs/foot
diff --git a/nixos/modules/programs/flashprog.nix b/nixos/modules/programs/flashprog.nix
new file mode 100644
index 000000000000..be153c1b6f18
--- /dev/null
+++ b/nixos/modules/programs/flashprog.nix
@@ -0,0 +1,28 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.flashprog;
+in
+{
+  options.programs.flashprog = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Installs flashprog and configures udev rules for programmers
+        used by flashprog.
+      '';
+    };
+    package = lib.mkPackageOption pkgs "flashprog" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+  };
+}
