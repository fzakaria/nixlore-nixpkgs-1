From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/filesystems: use new assertions/warnings format
Date: Mon, 16 Sep 2024 18:52:22 +0000
Message-ID: <342372.patch.7e40b6fa0ba9@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372/commits/7e40b6fa0ba96efd5df0fc739697aef8346b8efa
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 70 +++++++++++++++--------------
 1 file changed, 36 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index c2798d38ac02..5c220e38a8cb 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -17,6 +17,7 @@ let
     flip
     head
     literalExpression
+    mapAttrs
     mkDefault
     mkEnableOption
     mkIf
@@ -435,7 +436,7 @@ in
 
   config = {
 
-    assertions =
+    assertions.fileSystems =
       let
         ls = sep: concatMapStringsSep sep (x: x.mountPoint);
         resizableFSes = [
@@ -444,43 +445,44 @@ in
           "btrfs"
           "xfs"
         ];
-        notAutoResizable = fs: fs.autoResize && !(builtins.elem fs.fsType resizableFSes);
       in
-      [
-        {
+      {
+        topologicallySorted = {
           assertion = !(fileSystems' ? cycle);
-          message = "The ‘fileSystems’ option can't be topologically sorted: mountpoint dependency path ${ls " -> " fileSystems'.cycle} loops to ${ls ", " fileSystems'.loops}";
-        }
-        {
-          assertion = !(any notAutoResizable fileSystems);
-          message =
-            let
-              fs = head (filter notAutoResizable fileSystems);
-            in
-            ''
-              Mountpoint '${fs.mountPoint}': 'autoResize = true' is not supported for 'fsType = "${fs.fsType}"'
-              ${optionalString (fs.fsType == "auto") "fsType has to be explicitly set and"}
-              only the following support it: ${lib.concatStringsSep ", " resizableFSes}.
-            '';
-        }
-        {
-          assertion = !(any (fs: fs.formatOptions != null) fileSystems);
           message = ''
-            'fileSystems.<name>.formatOptions' has been removed, since
-            systemd-makefs does not support any way to provide formatting
-            options.
+            The ‘fileSystems’ option can't be topologically sorted:
+            mountpoint dependency path ${ls " -> " fileSystems'.cycle or [ ]} loops to ${
+              ls ", " fileSystems'.loops or [ ]
+            }
           '';
-        }
-      ]
-      ++ lib.map (fs: {
-        assertion = fs.label != null -> fs.device == "/dev/disk/by-label/${escape fs.label}";
-        message = ''
-          The filesystem with mount point ${fs.mountPoint} has its label and device set to inconsistent values:
-            label: ${toString fs.label}
-            device: ${toString fs.device}
-          'filesystems.<name>.label' and 'filesystems.<name>.device' are mutually exclusive. Please set only one.
-        '';
-      }) fileSystems;
+        };
+        resizable = mapAttrs (name: fs: {
+          assertion = fs.autoResize -> builtins.elem fs.fsType resizableFSes;
+          message = ''
+            Mountpoint '${fs.mountPoint}': 'autoResize = true' is not supported for 'fsType = "${fs.fsType}"'
+            ${optionalString (fs.fsType == "auto") "fsType has to be explicitly set and"}
+            only the following support it: ${lib.concatStringsSep ", " resizableFSes}.
+          '';
+        }) config.fileSystems;
+        formatOptionsDeprecated = mapAttrs (name: fs: {
+          assertion = fs.formatOptions == null;
+          message = ''
+            The filesystem with mount point ${fs.mountPoint} has its label and device set to inconsistent values:
+              label: ${toString fs.label}
+              device: ${toString fs.device}
+            'filesystems.<name>.label' and 'filesystems.<name>.device' are mutually exclusive. Please set only one.
+          '';
+        }) config.fileSystems;
+        consistentDeviceLabelMountPoint = mapAttrs (name: fs: {
+          assertion = fs.label != null -> fs.device == "/dev/disk/by-label/${escape fs.label}";
+          message = ''
+            The filesystem with mount point ${fs.mountPoint} has its label and device set to inconsistent values:
+              label: ${toString fs.label}
+              device: ${toString fs.device}
+            'filesystems.<name>.label' and 'filesystems.<name>.device' are mutually exclusive. Please set only one.
+          '';
+        }) config.fileSystems;
+      };
 
     # Export for use in other modules
     system.build.fileSystems = fileSystems;
