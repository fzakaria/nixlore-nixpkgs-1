From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xivlauncher: init module
Date: Mon, 07 Apr 2025 12:22:04 +0000
Message-ID: <396815.patch.24e5001576cc@nixpkgs.nixlore.dev>
In-Reply-To: <396815@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815/commits/24e5001576ccaed47ec1dc88069a4516eb61a47b
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/programs/xivlauncher.nix | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/xivlauncher.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5aa0af4c442c..87ce28d656f2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -342,6 +342,7 @@
   ./programs/winbox.nix
   ./programs/wireshark.nix
   ./programs/xastir.nix
+  ./programs/xivlauncher.nix
   ./programs/wshowkeys.nix
   ./programs/xfconf.nix
   ./programs/xfs_quota.nix
diff --git a/nixos/modules/programs/xivlauncher.nix b/nixos/modules/programs/xivlauncher.nix
new file mode 100644
index 000000000000..dc27c28677df
--- /dev/null
+++ b/nixos/modules/programs/xivlauncher.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.xivlauncher;
+in
+{
+  options.programs.xivlauncher = {
+    enable = lib.mkEnableOption "Custom launcher for FFXIV";
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.xivlauncher ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    sersorrel
+    witchof0x20
+    drakon64
+  ];
+}
