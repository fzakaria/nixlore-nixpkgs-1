From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/filesystems-overlayfs: add test for initrd -> userspace overlays
Date: Mon, 09 Sep 2024 12:16:55 +0000
Message-ID: <340763.patch.341179bfa2da@nixpkgs.nixlore.dev>
In-Reply-To: <340763@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763/commits/341179bfa2da981051fb9bffe6f4ed90f878eff7
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/filesystems-overlayfs.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/tests/filesystems-overlayfs.nix b/nixos/tests/filesystems-overlayfs.nix
index 79c75af81f1b..f79f45187be9 100644
--- a/nixos/tests/filesystems-overlayfs.nix
+++ b/nixos/tests/filesystems-overlayfs.nix
@@ -38,6 +38,14 @@ in
           };
           neededForBoot = true;
         };
+        "/initrd-real-root-overlay" = {
+          overlay = {
+            lowerdir = [ userspaceLowerdir ];
+            upperdir = "/run/upper"; # from initrd
+            workdir = "/run/work"; # from initrd
+            useStage1BaseDirectories = false;
+          };
+        };
         "/userspace-overlay" = {
           overlay = {
             lowerdir = [ userspaceLowerdir ];
@@ -69,6 +77,11 @@ in
       machine.succeed("touch /initrd-overlay/writable.txt")
       machine.succeed("findmnt --kernel --types overlay /initrd-overlay")
 
+    with subtest("Userspace overlay with upper/workdir in initrd"):
+      machine.wait_for_file("/initrd-real-root-overlay/userspace.txt", 5)
+      machine.succeed("touch /initrd-real-root-overlay/writable.txt")
+      machine.succeed("findmnt --kernel --types overlay /initrd-real-root-overlay")
+
     with subtest("Userspace overlay"):
       machine.wait_for_file("/userspace-overlay/userspace.txt", 5)
       machine.succeed("touch /userspace-overlay/writable.txt")
