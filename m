From: "sunder" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/programs/imsprog: init
Date: Sun, 25 Feb 2024 22:14:59 +0000
Message-ID: <291442.patch.e817e345af7b@nixpkgs.nixlore.dev>
In-Reply-To: <291442@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442/commits/e817e345af7b87def862258d6bdd1a8864dd73dd
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/imsprog.nix            | 22 +++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/imsprog.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 0905337de94d..153fcba20d4e 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -105,6 +105,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [ALVR](https://github.com/alvr-org/alvr), a VR desktop streamer. Available as [programs.alvr](#opt-programs.alvr.enable)
 
+- [IMSProg](https://github.com/bigbigmdm/IMSProg), a program to read, write EEPROM chips use the CH341A programmer device. Available as [programs.imsprog](#opt-programs.imsprog.enable)
+
 - [RustDesk](https://rustdesk.com), a full-featured open source remote control alternative for self-hosting and security with minimal configuration. Alternative to TeamViewer.
 
 - [Scrutiny](https://github.com/AnalogJ/scrutiny), a S.M.A.R.T monitoring tool for hard disks with a web frontend.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 41e369ac1c65..718298d7a4fa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -201,6 +201,7 @@
   ./programs/iay.nix
   ./programs/iftop.nix
   ./programs/i3lock.nix
+  ./programs/imsprog.nix
   ./programs/iotop.nix
   ./programs/java.nix
   ./programs/k3b.nix
diff --git a/nixos/modules/programs/imsprog.nix b/nixos/modules/programs/imsprog.nix
new file mode 100644
index 000000000000..226031d739fc
--- /dev/null
+++ b/nixos/modules/programs/imsprog.nix
@@ -0,0 +1,22 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.imsprog;
+in
+{
+  options.programs.imsprog = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Installs IMSProg and configures udev rules for programmers used by IMSProg.
+      '';
+    };
+    package = lib.mkPackageOption pkgs "imsprog" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+  };
+}
