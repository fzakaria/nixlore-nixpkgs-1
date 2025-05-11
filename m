From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/dotool: init module
Date: Sun, 11 May 2025 20:29:10 +0000
Message-ID: <406262.patch.2907c4e782de@nixpkgs.nixlore.dev>
In-Reply-To: <406262@nixpkgs.nixlore.dev>
References: <406262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406262/commits/2907c4e782de6db7e117cb3cae855fe999ea1ae6
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/dotool.nix             | 33 +++++++++++++++++++
 pkgs/by-name/do/dotool-udev-rules/package.nix |  6 +++-
 3 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/programs/dotool.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5326f1b216d5..c903398d2a89 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -197,6 +197,7 @@
   ./programs/digitalbitbox/default.nix
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
+  ./programs/dotool.nix
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/ecryptfs.nix
diff --git a/nixos/modules/programs/dotool.nix b/nixos/modules/programs/dotool.nix
new file mode 100644
index 000000000000..e8fd29c8e507
--- /dev/null
+++ b/nixos/modules/programs/dotool.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  cfg = config.programs.dotool;
+in
+{
+  meta.maintainers = with lib.maintainers; [ dtomvan ];
+
+  options.programs.dotool = {
+    enable = lib.mkEnableOption "Simulate keyboard/mouse with dotool";
+    allowedUsers = lib.mkOption {
+      description = "List of users which are allowed to use dotool without root permissions";
+      type = with lib.types; listOf (passwdEntry str);
+      default = [ ];
+      example = [ "alice" ];
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    hardware.uinput.enable = true;
+    environment.systemPackages = [ pkgs.dotool ];
+    services.udev.packages = [ pkgs.dotool-udev-rules ];
+    # in theory the dotool-udev-rules allows any user in input to use rootless
+    # dotool, but in practice is the /dev/uinput gated behind the uinput group
+    users.groups.input.members = cfg.allowedUsers;
+    users.groups.uinput.members = cfg.allowedUsers;
+  };
+}
diff --git a/pkgs/by-name/do/dotool-udev-rules/package.nix b/pkgs/by-name/do/dotool-udev-rules/package.nix
index a44d1f98b309..9af1c4ea531d 100644
--- a/pkgs/by-name/do/dotool-udev-rules/package.nix
+++ b/pkgs/by-name/do/dotool-udev-rules/package.nix
@@ -4,7 +4,11 @@
 }:
 
 ## Usage
-# In NixOS, set programs.dotool.enable = true;
+# In NixOS, set:
+# programs.dotool = {
+#   enable = true;
+#   allowedUsers = [ "alice" ];
+# };
 
 stdenv.mkDerivation {
   pname = "dotool-udev-rules";
