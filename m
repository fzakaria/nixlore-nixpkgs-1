From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] treewide: fix missreplaces of the migration command
Date: Sun, 03 Nov 2024 13:15:23 +0000
Message-ID: <353371.patch.a8e2021d266a@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371/commits/a8e2021d266abca46244fd9b5511f6c0d8cbc960
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/modules/system/boot/systemd.nix   | 2 +-
 nixos/modules/tasks/filesystems/zfs.nix | 2 +-
 nixos/tests/switch-test.nix             | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 28de7c63c213..6173fca20dbb 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -675,7 +675,7 @@ in
     systemd.services.systemd-udev-settle.restartIfChanged = false; # Causes long delays in nixos-rebuild
     systemd.targets.local-fs.unitConfig.X-StopOnReconfiguration = true;
     systemd.targets.remote-fs.unitConfig.X-StopOnReconfiguration = true;
-    systemd.targets.network-online.autoStart = true;
+    systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
     systemd.services.systemd-importd.environment = proxy_env;
     systemd.services.systemd-pstore.wantedBy = [ "sysinit.target" ]; # see #81138
 
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index b1ca0ab41333..52ec8e085a7c 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -785,7 +785,7 @@ in
 
       systemd.targets.zfs-import.wantedBy = [ "zfs.target" ];
 
-      systemd.targets.zfs.autoStart = true;
+      systemd.targets.zfs.wantedBy = [ "multi-user.target" ];
     })
 
     (lib.mkIf (cfgZfs.enabled && cfgExpandOnBoot != "disabled") {
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 60f0fd8427f1..1f53eade638c 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -541,7 +541,7 @@ in {
         };
 
         target.configuration = {
-          systemd.targets.test-target.autoStart = true;
+          systemd.targets.test-target.wantedBy = [ "multi-user.target" ];
           # We use this service to figure out whether the target was modified.
           # This is the only way because targets are filtered and therefore not
           # printed when they are started/stopped.
