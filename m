From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ociTools: refactor to be a generic dockerTools drop-in
Date: Mon, 17 Mar 2025 10:13:18 +0000
Message-ID: <390624.patch.6de63040608f@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624/commits/6de63040608f2265af8eb8ea0d67324385221332
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces a generic `toOCIImage` conversion function that converts
Docker-style tarballs to OCI directories or tarballs using `skopeo`.
This allows for building OCI [v1.2](https://opencontainers.org/posts/blog/2024-02-18-oci-runtime-spec-v1-2/)
images with in-tree nixpkgs tools.

This introduces a separate derivation for OCI images, which - obviously
- comes at a cost. However, I deemed that to be worth it here, due to
the sheer complexity an OCI builder would have to implement to keep up
with `dockerTools` otherwise.
---
 pkgs/build-support/oci/default.nix | 320 ++++++++++++++++++-----------
 1 file changed, 196 insertions(+), 124 deletions(-)

diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
index a9b67878d791..91c448b5bc5e 100644
--- a/pkgs/build-support/oci/default.nix
+++ b/pkgs/build-support/oci/default.nix
@@ -1,143 +1,215 @@
 {
   lib,
+  stdenvNoCC,
+  skopeo,
+  dockerTools,
   writeText,
-  runCommand,
   writeClosure,
+  runCommand,
 }:
 
-{
-  buildContainer =
+rec {
+  /*
+    toOCIImage is a generic conversion tool for converting Docker-style tarballs
+    into OCI images (directories or tarballs).
+
+    # Inputs
+    - `docker-tarball` (drv): The Docker-style tarball to convert. In most cases, this will
+      be the output of a `dockerTools.buildImage` call.
+    - `name` (string): The name of the resulting OCI image. If not provided, the name of the
+      Docker-style tarball will be used (with the `.tar.gz` suffix removed).
+    - `outputFormat` (string): The format of the resulting OCI image. Must be one of:
+      - `directory`: The output will be an OCI directory.
+      - `tarball`: The output will be a tarball of an OCI directory.
+  */
+  toOCIImage =
     {
-      args,
-      mounts ? { },
-      os ? "linux",
-      arch ? "x86_64",
-      readonly ? false,
+      docker-tarball,
+      name ? null,
+      outputFormat ? "directory",
     }:
     let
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
+      pname =
+        if name != null then
+          name
+        else if lib.hasAttr "name" docker-tarball then
+          "${lib.strings.removeSuffix ".tar.gz" docker-tarball.name}-oci"
+        else
+          throw "name must be provided if the `docker-tarball` input does not have a name attribute";
+
+      skopeoOutputFormats = {
+        directory = "oci";
+        tarball = "oci-archive";
       };
-      config = writeText "config.json" (
-        builtins.toJSON {
-          ociVersion = "1.0.0";
-          platform = {
-            inherit os arch;
-          };
+      skopeoOutputFormat =
+        skopeoOutputFormats."${outputFormat}" or throw
+          "`outputFormat` must be one of: ${lib.concatStringsSep ", " (lib.attrNames skopeoOutputFormats)}";
+    in
+    stdenvNoCC.mkDerivation {
+      inherit pname;
+      src = docker-tarball;
+      dontUnpack = true;
+      nativeBuildInputs = [ skopeo ];
+      buildPhase = ''
+        runHook preBuild
 
-          linux = {
-            namespaces = map (type: { inherit type; }) [
-              "pid"
-              "network"
-              "mount"
-              "ipc"
-              "uts"
-            ];
-          };
+        skopeo copy docker-archive:$src ${skopeoOutputFormat}:$out --insecure-policy --tmpdir .
 
-          root = {
-            path = "rootfs";
-            inherit readonly;
-          };
+        runHook postBuild
+      '';
+    };
+
+  # Convenience bindings for drop-in compatibility with `dockerTools`.
+  mkDockerToolsDropin =
+    target: args:
+    toOCIImage {
+      docker-tarball = (dockerTools."${target}" args);
+    }
+    // args.extraOCIArgs or { };
+
+  buildImage = mkDockerToolsDropin "buildImage";
+  buildLayeredImage = mkDockerToolsDropin "buildLayeredImage";
 
-          process = {
-            inherit args;
-            user = {
-              uid = 0;
-              gid = 0;
+  # THE BELOW INTERFACE IS DEPRECATED AND WILL BE REMOVED WITH THE 25.11 RELEASE.
+  buildContainer =
+    lib.warn
+      ''
+        `ociTools.buildContainer` is deprecated and will be removed in the 25.11 release.
+        Please use `ociTools.buildImage` instead.
+      ''
+      (
+        {
+          args,
+          mounts ? { },
+          os ? "linux",
+          arch ? "x86_64",
+          readonly ? false,
+        }:
+        let
+          sysMounts = {
+            "/proc" = {
+              type = "proc";
+              source = "proc";
+            };
+            "/dev" = {
+              type = "tmpfs";
+              source = "tmpfs";
+              options = [
+                "nosuid"
+                "strictatime"
+                "mode=755"
+                "size=65536k"
+              ];
+            };
+            "/dev/pts" = {
+              type = "devpts";
+              source = "devpts";
+              options = [
+                "nosuid"
+                "noexec"
+                "newinstance"
+                "ptmxmode=0666"
+                "mode=755"
+                "gid=5"
+              ];
+            };
+            "/dev/shm" = {
+              type = "tmpfs";
+              source = "shm";
+              options = [
+                "nosuid"
+                "noexec"
+                "nodev"
+                "mode=1777"
+                "size=65536k"
+              ];
+            };
+            "/dev/mqueue" = {
+              type = "mqueue";
+              source = "mqueue";
+              options = [
+                "nosuid"
+                "noexec"
+                "nodev"
+              ];
+            };
+            "/sys" = {
+              type = "sysfs";
+              source = "sysfs";
+              options = [
+                "nosuid"
+                "noexec"
+                "nodev"
+                "ro"
+              ];
+            };
+            "/sys/fs/cgroup" = {
+              type = "cgroup";
+              source = "cgroup";
+              options = [
+                "nosuid"
+                "noexec"
+                "nodev"
+                "relatime"
+                "ro"
+              ];
             };
-            cwd = "/";
           };
+          config = writeText "config.json" (
+            builtins.toJSON {
+              ociVersion = "1.0.0";
+              platform = {
+                inherit os arch;
+              };
+
+              linux = {
+                namespaces = map (type: { inherit type; }) [
+                  "pid"
+                  "network"
+                  "mount"
+                  "ipc"
+                  "uts"
+                ];
+              };
+
+              root = {
+                path = "rootfs";
+                inherit readonly;
+              };
 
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
+              process = {
+                inherit args;
+                user = {
+                  uid = 0;
+                  gid = 0;
+                };
+                cwd = "/";
+              };
+
+              mounts = lib.mapAttrsToList (
+                destination:
+                {
+                  type,
+                  source,
+                  options ? null,
+                }:
+                {
+                  inherit
+                    destination
+                    type
+                    source
+                    options
+                    ;
+                }
+              ) sysMounts;
             }
-          ) sysMounts;
-        }
+          );
+        in
+        runCommand "join" { } ''
+          set -o pipefail
+          mkdir -p $out/rootfs/{dev,proc,sys}
+          cp ${config} $out/config.json
+          xargs tar c < ${writeClosure args} | tar -xC $out/rootfs/
+        ''
       );
-    in
-    runCommand "join" { } ''
-      set -o pipefail
-      mkdir -p $out/rootfs/{dev,proc,sys}
-      cp ${config} $out/config.json
-      xargs tar c < ${writeClosure args} | tar -xC $out/rootfs/
-    '';
 }
