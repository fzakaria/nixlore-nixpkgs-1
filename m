From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ghostty: init
Date: Thu, 20 Feb 2025 12:54:00 +0000
Message-ID: <383645.patch.3f4e05d88252@nixpkgs.nixlore.dev>
In-Reply-To: <383645@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645/commits/3f4e05d8825224ca20eefef6532d3dc53754c7d2
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/ghostty.nix | 42 ++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 nixos/modules/programs/ghostty.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0c7cd28ccf69..268176072d25 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -211,6 +211,7 @@
   ./programs/gdk-pixbuf.nix
   ./programs/geary.nix
   ./programs/ghidra.nix
+  ./programs/ghostty.nix
   ./programs/git.nix
   ./programs/git-worktree-switcher.nix
   ./programs/gnome-disks.nix
diff --git a/nixos/modules/programs/ghostty.nix b/nixos/modules/programs/ghostty.nix
new file mode 100644
index 000000000000..1e0ce912e204
--- /dev/null
+++ b/nixos/modules/programs/ghostty.nix
@@ -0,0 +1,42 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.ghostty;
+in
+{
+  options.programs.ghostty = {
+    enable = lib.mkEnableOption "ghostty terminal emulator";
+
+    package = lib.mkPackageOption pkgs "ghostty" { };
+
+    settings = lib.mkOption {
+      type = with lib.types; attrsOf (either singleLineStr (listOf singleLineStr));
+      default = { };
+      description = ''
+        Configuration for ghostty terminal emulator. See <https://ghostty.org/docs/config/reference> for details.
+      '';
+      example = {
+        font-size = "12";
+        keybind = [
+          "performable:ctrl+c=copy_to_clipboard"
+          "ctrl+v=paste_from_clipboard"
+        ];
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      systemPackages = [ (cfg.package.override { inherit (cfg) settings; }) ];
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ linsui ];
+  };
+}
