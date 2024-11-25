From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bazecor: init
Date: Mon, 25 Nov 2024 22:35:59 +0000
Message-ID: <359143.patch.672b3f89455b@nixpkgs.nixlore.dev>
In-Reply-To: <359143@nixpkgs.nixlore.dev>
References: <359143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359143/commits/672b3f89455b595ca7b66557e106baae278f7231
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/bazecor.nix            | 25 +++++++++++++++++++
 3 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/programs/bazecor.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 0db6aded4ea9..f6d2af36657c 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -12,6 +12,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [Bazecor](https://github.com/Dygmalab/Bazecor), the graphical configurator for Dygma Products.
+
 - [Kimai](https://www.kimai.org/), a web-based multi-user time-tracking application. Available as [services.kimai](options.html#opt-services.kimai).
 
 - [Omnom](https://github.com/asciimoo/omnom), a webpage bookmarking and snapshotting service. Available as [services.omnom](options.html#opt-services.omnom.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eaff9dc318df..c6a77cb471fc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -160,6 +160,7 @@
   ./programs/bash/blesh.nix
   ./programs/bash/ls-colors.nix
   ./programs/bash/undistract-me.nix
+  ./programs/bazecor.nix
   ./programs/bcc.nix
   ./programs/benchexec.nix
   ./programs/browserpass.nix
diff --git a/nixos/modules/programs/bazecor.nix b/nixos/modules/programs/bazecor.nix
new file mode 100644
index 000000000000..97f7f685d22c
--- /dev/null
+++ b/nixos/modules/programs/bazecor.nix
@@ -0,0 +1,25 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.bazecor;
+in
+{
+  meta.maintainers = with lib.maintainers; [ amesgen ];
+
+  options = {
+    programs.bazecor = {
+      enable = lib.mkEnableOption "Bazecor, the graphical configurator for Dygma Products";
+      package = lib.mkPackageOption pkgs "bazecor" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+  };
+}
