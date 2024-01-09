From: "Kyle Ondy" <kyle@ondy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sanoid: add missing support for pruning
Date: Tue, 09 Jan 2024 18:01:38 +0000
Message-ID: <279877.patch.145d6311de84@nixpkgs.nixlore.dev>
In-Reply-To: <279877@nixpkgs.nixlore.dev>
References: <279877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279877/commits/145d6311de840c0ca5228775a23c713f1ed024f2
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the needed systemctl unit to prune snapshots created by
sanoid as defined in sanoid's configuration.

The `sanoid-prune` service is based upon the upstream [1] unit file.
The tweaks to the existing `sanoid` unit were also based upon the
upstream unit [2] file.

[1]: https://github.com/jimsalterjrs/sanoid/blob/61000c9da2f8762424ba2de8a49abb1b7ec5154d/packages/debian/sanoid-prune.service
[2]: https://github.com/jimsalterjrs/sanoid/blob/61000c9da2f8762424ba2de8a49abb1b7ec5154d/packages/debian/sanoid.service
---
 nixos/modules/services/backup/sanoid.nix | 64 ++++++++++++++++--------
 1 file changed, 44 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index 46d1de4ed934..9ca004a86ab9 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -177,27 +177,51 @@ in
       (mapAttrs (d: v: v) cfg.datasets)
     ];
 
-    systemd.services.sanoid = {
-      description = "Sanoid snapshot service";
-      serviceConfig = {
-        ExecStartPre = (map (buildAllowCommand "allow" [ "snapshot" "mount" "destroy" ]) datasets);
-        ExecStopPost = (map (buildAllowCommand "unallow" [ "snapshot" "mount" "destroy" ]) datasets);
-        ExecStart = lib.escapeShellArgs ([
-          "${cfg.package}/bin/sanoid"
-          "--cron"
-          "--configdir"
-          (pkgs.writeTextDir "sanoid.conf" configFile)
-        ] ++ cfg.extraArgs);
-        User = "sanoid";
-        Group = "sanoid";
-        DynamicUser = true;
-        RuntimeDirectory = "sanoid";
-        CacheDirectory = "sanoid";
+    systemd.services = {
+      sanoid = {
+        description = "Sanoid snapshot service";
+        serviceConfig = {
+          ExecStartPre = (map (buildAllowCommand "allow" [ "snapshot" "mount" "destroy" ]) datasets);
+          ExecStopPost = (map (buildAllowCommand "unallow" [ "snapshot" "mount" "destroy" ]) datasets);
+          ExecStart = lib.escapeShellArgs ([
+            "${cfg.package}/bin/sanoid"
+            "--cron"
+            "--configdir"
+            (pkgs.writeTextDir "sanoid.conf" configFile)
+          ] ++ cfg.extraArgs);
+          User = "sanoid";
+          Group = "sanoid";
+          DynamicUser = true;
+          RuntimeDirectory = "sanoid";
+          CacheDirectory = "sanoid";
+        };
+        # Prevents missing snapshots during DST changes
+        environment.TZ = "UTC";
+        after = [ "zfs.target" ];
+        wants = [ "sanoid-prune.service" ];
+        before = [ "sanoid-prune.service" ];
+        startAt = cfg.interval;
+      };
+      sanoid-prune = {
+        description = "Cleanup ZFS Pool";
+        serviceConfig = {
+          ExecStart = lib.escapeShellArgs ([
+            "${cfg.package}/bin/sanoid"
+            "--prune-snapshots"
+            "--configdir"
+            (pkgs.writeTextDir "sanoid.conf" configFile)
+          ] ++ cfg.extraArgs);
+          User = "sanoid";
+          Group = "sanoid";
+          DynamicUser = true;
+          RuntimeDirectory = "sanoid";
+          CacheDirectory = "sanoid";
+        };
+        # Prevents missing snapshots during DST changes
+        environment.TZ = "UTC";
+        after = [ "zfs.target" "sanoid.target" ];
+        requires = [ "zfs.target" ];
       };
-      # Prevents missing snapshots during DST changes
-      environment.TZ = "UTC";
-      after = [ "zfs.target" ];
-      startAt = cfg.interval;
     };
   };
 
