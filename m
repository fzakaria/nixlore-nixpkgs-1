From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] ociTools: move to `oci` directory
Date: Mon, 17 Mar 2025 10:13:17 +0000
Message-ID: <390624.patch.c01d2fa61e47@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624/commits/c01d2fa61e47231446bdf58a9231938e6fc4e12c
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aligns `ociTools` with `dockerTools` (and all other
language-specific build support tools) in the nixpkgs tree by moving it
from the `oci-tools` subdirectory to an `oci` subdirectory.
---
 pkgs/build-support/oci-tools/default.nix | 143 -----------------------
 pkgs/build-support/oci/default.nix       | 143 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |   2 +-
 3 files changed, 144 insertions(+), 144 deletions(-)
 delete mode 100644 pkgs/build-support/oci-tools/default.nix
 create mode 100644 pkgs/build-support/oci/default.nix

diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
deleted file mode 100644
index a9b67878d791..000000000000
--- a/pkgs/build-support/oci-tools/default.nix
+++ /dev/null
@@ -1,143 +0,0 @@
-{
-  lib,
-  writeText,
-  runCommand,
-  writeClosure,
-}:
-
-{
-  buildContainer =
-    {
-      args,
-      mounts ? { },
-      os ? "linux",
-      arch ? "x86_64",
-      readonly ? false,
-    }:
-    let
-      sysMounts = {
-        "/proc" = {
-          type = "proc";
-          source = "proc";
-        };
-        "/dev" = {
-          type = "tmpfs";
-          source = "tmpfs";
-          options = [
-            "nosuid"
-            "strictatime"
-            "mode=755"
-            "size=65536k"
-          ];
-        };
-        "/dev/pts" = {
-          type = "devpts";
-          source = "devpts";
-          options = [
-            "nosuid"
-            "noexec"
-            "newinstance"
-            "ptmxmode=0666"
-            "mode=755"
-            "gid=5"
-          ];
-        };
-        "/dev/shm" = {
-          type = "tmpfs";
-          source = "shm";
-          options = [
-            "nosuid"
-            "noexec"
-            "nodev"
-            "mode=1777"
-            "size=65536k"
-          ];
-        };
-        "/dev/mqueue" = {
-          type = "mqueue";
-          source = "mqueue";
-          options = [
-            "nosuid"
-            "noexec"
-            "nodev"
-          ];
-        };
-        "/sys" = {
-          type = "sysfs";
-          source = "sysfs";
-          options = [
-            "nosuid"
-            "noexec"
-            "nodev"
-            "ro"
-          ];
-        };
-        "/sys/fs/cgroup" = {
-          type = "cgroup";
-          source = "cgroup";
-          options = [
-            "nosuid"
-            "noexec"
-            "nodev"
-            "relatime"
-            "ro"
-          ];
-        };
-      };
-      config = writeText "config.json" (
-        builtins.toJSON {
-          ociVersion = "1.0.0";
-          platform = {
-            inherit os arch;
-          };
-
-          linux = {
-            namespaces = map (type: { inherit type; }) [
-              "pid"
-              "network"
-              "mount"
-              "ipc"
-              "uts"
-            ];
-          };
-
-          root = {
-            path = "rootfs";
-            inherit readonly;
-          };
-
-          process = {
-            inherit args;
-            user = {
-              uid = 0;
-              gid = 0;
-            };
-            cwd = "/";
-          };
-
-          mounts = lib.mapAttrsToList (
-            destination:
-            {
-              type,
-              source,
-              options ? null,
-            }:
-            {
-              inherit
-                destination
-                type
-                source
-                options
-                ;
-            }
-          ) sysMounts;
-        }
-      );
-    in
-    runCommand "join" { } ''
-      set -o pipefail
-      mkdir -p $out/rootfs/{dev,proc,sys}
-      cp ${config} $out/config.json
-      xargs tar c < ${writeClosure args} | tar -xC $out/rootfs/
-    '';
-}
diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
new file mode 100644
index 000000000000..a9b67878d791
--- /dev/null
+++ b/pkgs/build-support/oci/default.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  writeText,
+  runCommand,
+  writeClosure,
+}:
+
+{
+  buildContainer =
+    {
+      args,
+      mounts ? { },
+      os ? "linux",
+      arch ? "x86_64",
+      readonly ? false,
+    }:
+    let
+      sysMounts = {
+        "/proc" = {
+          type = "proc";
+          source = "proc";
+        };
+        "/dev" = {
+          type = "tmpfs";
+          source = "tmpfs";
+          options = [
+            "nosuid"
+            "strictatime"
+            "mode=755"
+            "size=65536k"
+          ];
+        };
+        "/dev/pts" = {
+          type = "devpts";
+          source = "devpts";
+          options = [
+            "nosuid"
+            "noexec"
+            "newinstance"
+            "ptmxmode=0666"
+            "mode=755"
+            "gid=5"
+          ];
+        };
+        "/dev/shm" = {
+          type = "tmpfs";
+          source = "shm";
+          options = [
+            "nosuid"
+            "noexec"
+            "nodev"
+            "mode=1777"
+            "size=65536k"
+          ];
+        };
+        "/dev/mqueue" = {
+          type = "mqueue";
+          source = "mqueue";
+          options = [
+            "nosuid"
+            "noexec"
+            "nodev"
+          ];
+        };
+        "/sys" = {
+          type = "sysfs";
+          source = "sysfs";
+          options = [
+            "nosuid"
+            "noexec"
+            "nodev"
+            "ro"
+          ];
+        };
+        "/sys/fs/cgroup" = {
+          type = "cgroup";
+          source = "cgroup";
+          options = [
+            "nosuid"
+            "noexec"
+            "nodev"
+            "relatime"
+            "ro"
+          ];
+        };
+      };
+      config = writeText "config.json" (
+        builtins.toJSON {
+          ociVersion = "1.0.0";
+          platform = {
+            inherit os arch;
+          };
+
+          linux = {
+            namespaces = map (type: { inherit type; }) [
+              "pid"
+              "network"
+              "mount"
+              "ipc"
+              "uts"
+            ];
+          };
+
+          root = {
+            path = "rootfs";
+            inherit readonly;
+          };
+
+          process = {
+            inherit args;
+            user = {
+              uid = 0;
+              gid = 0;
+            };
+            cwd = "/";
+          };
+
+          mounts = lib.mapAttrsToList (
+            destination:
+            {
+              type,
+              source,
+              options ? null,
+            }:
+            {
+              inherit
+                destination
+                type
+                source
+                options
+                ;
+            }
+          ) sysMounts;
+        }
+      );
+    in
+    runCommand "join" { } ''
+      set -o pipefail
+      mkdir -p $out/rootfs/{dev,proc,sys}
+      cp ${config} $out/config.json
+      xargs tar c < ${writeClosure args} | tar -xC $out/rootfs/
+    '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b166db126cb..9c192b081e2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -771,7 +771,7 @@ with pkgs;
 
   nix-gitignore = callPackage ../build-support/nix-gitignore { };
 
-  ociTools = callPackage ../build-support/oci-tools { };
+  ociTools = callPackage ../build-support/oci { };
 
   inherit (callPackages ../build-support/setup-hooks/patch-rc-path-hooks { })
     patchRcPathBash
