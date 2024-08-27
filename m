From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/filesystems: init bindfs
Date: Tue, 27 Aug 2024 12:17:32 +0000
Message-ID: <337697.patch.8032f77462fb@nixpkgs.nixlore.dev>
In-Reply-To: <337697@nixpkgs.nixlore.dev>
References: <337697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337697/commits/8032f77462fbc681c0ca617102c37f97137641c4
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/tasks/filesystems/bindfs.nix | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 nixos/modules/tasks/filesystems/bindfs.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cf79c8b4792b..2f9081f9cea0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1643,6 +1643,7 @@
   ./tasks/filesystems.nix
   ./tasks/filesystems/apfs.nix
   ./tasks/filesystems/bcachefs.nix
+  ./tasks/filesystems/bindfs.nix
   ./tasks/filesystems/btrfs.nix
   ./tasks/filesystems/cifs.nix
   ./tasks/filesystems/ecryptfs.nix
diff --git a/nixos/modules/tasks/filesystems/bindfs.nix b/nixos/modules/tasks/filesystems/bindfs.nix
new file mode 100644
index 000000000000..a99829a04a0a
--- /dev/null
+++ b/nixos/modules/tasks/filesystems/bindfs.nix
@@ -0,0 +1,15 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  config = lib.mkIf (config.boot.supportedFilesystems."fuse.bindfs" or false) {
+    system.fsPackages = [ pkgs.bindfs ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+}
