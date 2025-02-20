From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ghostty: init
Date: Thu, 20 Feb 2025 18:50:33 +0000
Message-ID: <383728.patch.b1c894c0e281@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728/commits/b1c894c0e281d64f6957d4d196a8f52b6b7b5a13
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/ghostty.nix            | 56 +++++++++++++++++++
 3 files changed, 59 insertions(+)
 create mode 100644 nixos/modules/programs/ghostty.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 4d7306ddf87e..915a4f1fb79a 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -115,6 +115,8 @@
 
 - [agorakit](https://github.com/agorakit/agorakit), an organization tool for citizens' collectives. Available with [services.agorakit](options.html#opt-services.agorakit.enable).
 
+- [Ghostty](https://ghostty.org), a fast, feature-rich, and cross-platform terminal emulator. Available as [programs.ghostty](#opt-programs.ghostty.enable).
+
 - [vivid](https://github.com/sharkdp/vivid), a generator for LS_COLOR. Available as [programs.vivid](#opt-programs.vivid.enable).
 
 - [waagent](https://github.com/Azure/WALinuxAgent), the Microsoft Azure Linux Agent (waagent) manages Linux provisioning and VM interaction with the Azure Fabric Controller. Available with [services.waagent](options.html#opt-services.waagent.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a09388b9058a..2e870f58864e 100644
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
index 000000000000..3f7de2dbd9ab
--- /dev/null
+++ b/nixos/modules/programs/ghostty.nix
@@ -0,0 +1,56 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.ghostty;
+
+  configurationFileFormat = pkgs.formats.keyValue {
+    listsAsDuplicateKeys = true;
+    mkKeyValue = lib.generators.mkKeyValueDefault { } " = ";
+  };
+in
+
+{
+  options.programs.ghostty = {
+    enable = lib.mkEnableOption "ghostty terminal emulator";
+
+    package = lib.mkPackageOption pkgs "ghostty" { } // {
+      apply =
+        pkg:
+        pkg.override (old: {
+          settings = old.settings or { } // cfg.settings;
+        });
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = configurationFileFormat.type;
+      };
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
+      systemPackages = [ cfg.package ];
+    };
+  };
+
+  meta = {
+    inherit (pkgs.ghostty.meta) maintainers;
+  };
+}
