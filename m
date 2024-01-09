From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/filesystems: init sshfs
Date: Tue, 09 Jan 2024 23:20:57 +0000
Message-ID: <279923.patch.df5728a4f4f5@nixpkgs.nixlore.dev>
In-Reply-To: <279923@nixpkgs.nixlore.dev>
References: <279923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279923/commits/df5728a4f4f5a365be96075a698d2b7013ee725f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             | 1 +
 nixos/modules/tasks/filesystems/sshfs.nix | 7 +++++++
 2 files changed, 8 insertions(+)
 create mode 100644 nixos/modules/tasks/filesystems/sshfs.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 36f34e50d595..33963115b23b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1509,6 +1509,7 @@
   ./tasks/filesystems/nfs.nix
   ./tasks/filesystems/ntfs.nix
   ./tasks/filesystems/reiserfs.nix
+  ./tasks/filesystems/sshfs.nix
   ./tasks/filesystems/squashfs.nix
   ./tasks/filesystems/unionfs-fuse.nix
   ./tasks/filesystems/vboxsf.nix
diff --git a/nixos/modules/tasks/filesystems/sshfs.nix b/nixos/modules/tasks/filesystems/sshfs.nix
new file mode 100644
index 000000000000..cd71dda16d8b
--- /dev/null
+++ b/nixos/modules/tasks/filesystems/sshfs.nix
@@ -0,0 +1,7 @@
+{ config, lib, pkgs, ... }:
+
+{
+  config = lib.mkIf (lib.any (fs: fs == "sshfs" || fs == "fuse.sshfs") config.boot.supportedFilesystems) {
+    system.fsPackages = [ pkgs.sshfs ];
+  };
+}
