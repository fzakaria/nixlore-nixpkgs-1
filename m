From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/profiles/base: nixfmt
Date: Tue, 03 Dec 2024 14:02:08 +0000
Message-ID: <361461.patch.5e2d52c43069@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461/commits/5e2d52c43069bc9130a1aefdcfad8bf5c7c75166
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/base.nix | 70 +++++++++++++++++----------------
 1 file changed, 36 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index d7ae52c00605..0fbf22d9cbcb 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -11,44 +11,46 @@
 {
   # Include some utilities that are useful for installing or repairing
   # the system.
-  environment.systemPackages = [
-    pkgs.w3m-nographics # needed for the manual anyway
-    pkgs.testdisk # useful for repairing boot problems
-    pkgs.ms-sys # for writing Microsoft boot sectors / MBRs
-    pkgs.efibootmgr
-    pkgs.efivar
-    pkgs.parted
-    pkgs.gptfdisk
-    pkgs.ddrescue
-    pkgs.ccrypt
-    pkgs.cryptsetup # needed for dm-crypt volumes
+  environment.systemPackages =
+    [
+      pkgs.w3m-nographics # needed for the manual anyway
+      pkgs.testdisk # useful for repairing boot problems
+      pkgs.ms-sys # for writing Microsoft boot sectors / MBRs
+      pkgs.efibootmgr
+      pkgs.efivar
+      pkgs.parted
+      pkgs.gptfdisk
+      pkgs.ddrescue
+      pkgs.ccrypt
+      pkgs.cryptsetup # needed for dm-crypt volumes
 
-    # Some text editors.
-    pkgs.vim
+      # Some text editors.
+      pkgs.vim
 
-    # Some networking tools.
-    pkgs.fuse
-    pkgs.fuse3
-    pkgs.sshfs-fuse
-    pkgs.socat
-    pkgs.screen
-    pkgs.tcpdump
+      # Some networking tools.
+      pkgs.fuse
+      pkgs.fuse3
+      pkgs.sshfs-fuse
+      pkgs.socat
+      pkgs.screen
+      pkgs.tcpdump
 
-    # Hardware-related tools.
-    pkgs.sdparm
-    pkgs.hdparm
-    pkgs.smartmontools # for diagnosing hard disks
-    pkgs.pciutils
-    pkgs.usbutils
-    pkgs.nvme-cli
+      # Hardware-related tools.
+      pkgs.sdparm
+      pkgs.hdparm
+      pkgs.smartmontools # for diagnosing hard disks
+      pkgs.pciutils
+      pkgs.usbutils
+      pkgs.nvme-cli
 
-    # Some compression/archiver tools.
-    pkgs.unzip
-    pkgs.zip
-  ] ++
-  # Upstream bug?
-  # https://github.com/koverstreet/bcachefs-tools/issues/276
-  lib.optional (config.boot.supportedFilesystems.bcachefs or false) pkgs.keyutils;
+      # Some compression/archiver tools.
+      pkgs.unzip
+      pkgs.zip
+    ]
+    ++
+    # Upstream bug?
+    # https://github.com/koverstreet/bcachefs-tools/issues/276
+    lib.optional (config.boot.supportedFilesystems.bcachefs or false) pkgs.keyutils;
 
   # Include support for various filesystems and tools to create / manipulate them.
   boot.supportedFilesystems = lib.mkMerge [
