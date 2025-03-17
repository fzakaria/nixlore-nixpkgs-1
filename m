From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] nixos/iosched: exclude loop devices by default
Date: Mon, 17 Mar 2025 20:56:25 +0000
Message-ID: <390765.patch.8f23b8302ced@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/8f23b8302ced3aaf37b87e0c315ef4b22c68beb9
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54bd09a515fba7923c225364f379625f426b5a0f)
---
 nixos/modules/hardware/iosched.nix | 101 ++++++++++++++++++++---------
 nixos/tests/iosched.nix            |   3 +
 2 files changed, 73 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
index a7a4a2b41682..bd2511131eb3 100644
--- a/nixos/modules/hardware/iosched.nix
+++ b/nixos/modules/hardware/iosched.nix
@@ -6,24 +6,53 @@
 }:
 
 let
+  inherit (lib)
+    concatLines
+    concatStringsSep
+    mapAttrsToList
+    optional
+    optionals
+
+    mkIf
+    mkOption
+    types
+    ;
+
   cfg = config.hardware.block;
   escape = lib.strings.escape [ ''"'' ];
+
   udevValue = types.addCheck types.nonEmptyStr (x: builtins.match "[^\n\r]*" x != null) // {
     name = "udevValue";
     description = "udev rule value";
     descriptionClass = "noun";
   };
 
-  inherit (lib)
-    mkIf
-    mkOption
-    types
-
-    concatLines
-    concatStringsSep
-    mapAttrsToList
-    optional
-    ;
+  udevRule =
+    {
+      rotational ? null,
+      include ? null,
+      exclude ? null,
+      scheduler,
+    }:
+    concatStringsSep ", " (
+      [
+        ''SUBSYSTEM=="block"''
+        ''ACTION=="add|change"''
+        ''TEST=="queue/scheduler"''
+      ]
+      ++ optionals (rotational != null) [
+        ''ATTR{queue/rotational}=="${if rotational then "1" else "0"}"''
+      ]
+      ++ optionals (include != null) [
+        ''KERNEL=="${escape include}"''
+      ]
+      ++ optionals (exclude != null) [
+        ''KERNEL!="${escape exclude}"''
+      ]
+      ++ [
+        ''ATTR{queue/scheduler}="${escape scheduler}"''
+      ]
+    );
 in
 {
   options.hardware.block = {
@@ -54,6 +83,22 @@ in
       example = "bfq";
     };
 
+    defaultSchedulerExclude = mkOption {
+      type = types.nullOr udevValue;
+      default = "loop[0-9]*";
+      description = ''
+        Device name pattern to exclude from default scheduler assignment
+        through {option}`config.hardware.block.defaultScheduler` and
+        {option}`config.hardware.block.defaultSchedulerRotational`.
+
+        By default this excludes loop devices which generally do not benefit
+        from extra I/O scheduling in addition to the scheduling already
+        performed for their backing devices.
+
+        This setting does not affect {option}`config.hardware.block.scheduler`.
+      '';
+    };
+
     scheduler = mkOption {
       type = types.attrsOf udevValue;
       default = { };
@@ -120,27 +165,21 @@ in
         services.udev.packages = [
           (pkgs.writeTextDir "etc/udev/rules.d/98-block-io-scheduler.rules" (
             concatLines (
-              map (concatStringsSep ", ") (
-                optional (cfg.defaultScheduler != null) [
-                  ''SUBSYSTEM=="block"''
-                  ''ACTION=="add|change"''
-                  ''TEST=="queue/scheduler"''
-                  ''ATTR{queue/scheduler}="${escape cfg.defaultScheduler}"''
-                ]
-                ++ optional (cfg.defaultSchedulerRotational != null) [
-                  ''SUBSYSTEM=="block"''
-                  ''ACTION=="add|change"''
-                  ''ATTR{queue/rotational}=="1"''
-                  ''TEST=="queue/scheduler"''
-                  ''ATTR{queue/scheduler}="${escape cfg.defaultSchedulerRotational}"''
-                ]
-                ++ mapAttrsToList (name: sched: [
-                  ''SUBSYSTEM=="block"''
-                  ''ACTION=="add|change"''
-                  ''KERNEL=="${escape name}"''
-                  ''ATTR{queue/scheduler}="${escape sched}"''
-                ]) cfg.scheduler
-              )
+              optional (cfg.defaultScheduler != null) (udevRule {
+                exclude = cfg.defaultSchedulerExclude;
+                scheduler = cfg.defaultScheduler;
+              })
+              ++ optional (cfg.defaultSchedulerRotational != null) (udevRule {
+                rotational = true;
+                exclude = cfg.defaultSchedulerExclude;
+                scheduler = cfg.defaultSchedulerRotational;
+              })
+              ++ mapAttrsToList (
+                include: scheduler:
+                udevRule {
+                  inherit include scheduler;
+                }
+              ) cfg.scheduler
             )
           ))
         ];
diff --git a/nixos/tests/iosched.nix b/nixos/tests/iosched.nix
index 5b9e8049ce1d..92870e3ae603 100644
--- a/nixos/tests/iosched.nix
+++ b/nixos/tests/iosched.nix
@@ -63,6 +63,9 @@ import ./make-test-python.nix (
       check_scheduler("sdb", "mq-deadline")
       check_scheduler("nvme0n1", "kyber")
       check_scheduler("mmcblk0", "bfq")
+
+      machine.succeed("tmp=\"$(mktemp)\"; losetup /dev/loop0 \"$tmp\"")
+      check_scheduler("loop0", "none")
     '';
   }
 )
