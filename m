From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: relax users.mutableUsers requirement
Date: Sun, 26 May 2024 17:38:45 +0000
Message-ID: <314901.patch.c4b1d1f2c6b9@nixpkgs.nixlore.dev>
In-Reply-To: <314901@nixpkgs.nixlore.dev>
References: <314901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314901/commits/c4b1d1f2c6b9cd070a4eeca51e643723f6402979
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/etc-activation.nix | 14 +++++++-------
 nixos/tests/systemd-sysusers-immutable.nix  |  7 ++++++-
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index f47fd771c659..9579a9c96118 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -23,16 +23,16 @@
           message = "`system.etc.overlay.mutable = false` requires `systemd.sysusers.enable`";
         }
         {
-          assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.6";
-          message = "`system.etc.overlay.enable requires a newer kernel, at least version 6.6";
-        }
-        {
-          assertion = config.systemd.sysusers.enable -> (config.users.mutableUsers == config.system.etc.overlay.mutable);
+          assertion = (config.systemd.sysusers.enable && config.users.mutableUsers) -> config.system.etc.overlay.mutable;
           message = ''
-            When using systemd-sysusers and mounting `/etc` via an overlay, users
-            can only be mutable when `/etc` is mutable and vice versa.
+            When using systemd-sysusers and mounting `/etc` via an overlay,
+            user mutability requires `system.etc.overlay.mutable`.
           '';
         }
+        {
+          assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.6";
+          message = "`system.etc.overlay.enable requires a newer kernel, at least version 6.6";
+        }
       ];
 
       boot.initrd.availableKernelModules = [ "loop" "erofs" "overlay" ];
diff --git a/nixos/tests/systemd-sysusers-immutable.nix b/nixos/tests/systemd-sysusers-immutable.nix
index 42cbf84d175e..1f603d5089ed 100644
--- a/nixos/tests/systemd-sysusers-immutable.nix
+++ b/nixos/tests/systemd-sysusers-immutable.nix
@@ -12,10 +12,15 @@ in
 
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
-  nodes.machine = {
+  nodes.machine = { pkgs, ... }: {
     systemd.sysusers.enable = true;
     users.mutableUsers = false;
 
+    # Prerequisites
+    system.etc.overlay.enable = true;
+    boot.initrd.systemd.enable = true;
+    boot.kernelPackages = pkgs.linuxPackages_latest;
+
     # Override the empty root password set by the test instrumentation
     users.users.root.hashedPasswordFile = lib.mkForce null;
     users.users.root.initialHashedPassword = rootPassword;
