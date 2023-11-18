From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] singularity-tools: split buildImage into reusable parts
Date: Sat, 18 Nov 2023 00:09:13 +0000
Message-ID: <268199.patch.6d6de78f8719@nixpkgs.nixlore.dev>
In-Reply-To: <268199@nixpkgs.nixlore.dev>
References: <268199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268199/commits/6d6de78f8719a0ee3afa3fdd94814e976e4d828b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the build steps used by buildImage into

*   buildSandboxFromContents
*   buildImageFromSandbox
*   buildImageInLinuxVM

Attach buildScriptBin package to the passthru of each of the returned
package (except for those returned by *InLinuxVM), making it possible to
build images outside the Nix Store by simply executing the
buildScriptBin package.

Make this toolset extensible.

Add argument supportImageRunning for buildImageInLinuxVM.

Add runImageInLinuxVM.
---
 .../singularity-tools/default.nix             | 327 +++++++++++++-----
 1 file changed, 238 insertions(+), 89 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index e85e1fe978aa..da120bc980b6 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -5,6 +5,7 @@
   vmTools,
   writeClosure,
   writeScript,
+  writeShellScriptBin,
   e2fsprogs,
   util-linux,
   bash,
@@ -15,109 +16,257 @@
 let
   defaultSingularity = singularity;
 in
-rec {
-  shellScript =
-    name: text:
-    writeScript name ''
-      #!${runtimeShell}
-      set -e
-      ${text}
-    '';
-
-  mkLayer =
-    {
-      name,
-      contents ? [ ],
-      # May be "apptainer" instead of "singularity"
-      projectName ? (singularity.projectName or "singularity"),
-    }:
-    runCommand "${projectName}-layer-${name}" { inherit contents; } ''
-      mkdir $out
-      for f in $contents ; do
-        cp -ra $f $out/
-      done
-    '';
-
-  buildImage =
+lib.makeExtensible (self: {
+  buildSandboxFromContents =
+    let
+      shellScript =
+        name: text:
+        writeScript name ''
+          #!${runtimeShell}
+          set -e
+          ${text}
+        '';
+    in
     {
       name,
       contents ? [ ],
-      diskSize ? 1024,
       runScript ? "#!${stdenv.shell}\nexec /bin/sh",
-      runAsRoot ? null,
-      memSize ? 1024,
-      singularity ? defaultSingularity,
+      runAsRoot ? "",
+      projectName ? defaultSingularity.projectName or "singularity",
     }:
     let
-      projectName = singularity.projectName or "singularity";
+      layerClosure = writeClosure (
+        contents
+        ++ [
+          bash
+          runScriptFile
+        ]
+      );
       runAsRootFile = shellScript "run-as-root.sh" runAsRoot;
       runScriptFile = shellScript "run-script.sh" runScript;
-      result = vmTools.runInLinuxVM (
-        runCommand "${projectName}-image-${name}.sif"
-          {
-            buildInputs = [
-              singularity
-              e2fsprogs
-              util-linux
-            ];
-            layerClosure = writeClosure contents;
-            preVM = vmTools.createEmptyImage {
-              size = diskSize;
-              fullName = "${projectName}-run-disk";
-            };
-            inherit memSize;
-          }
-          ''
-            rm -rf $out
-            mkdir disk
-            mkfs -t ext3 -b 4096 /dev/${vmTools.hd}
-            mount /dev/${vmTools.hd} disk
-            mkdir -p disk/img
-            cd disk/img
-            mkdir proc sys dev
+      buildScriptBin = writeShellScriptBin "build-sandbox" ''
+        if [ "$#" -lt 1 ]; then
+          echo "Expect SANDBOX_PATH" >&2
+          exit 1
+        fi
+        pathSandbox="$1"
+        cd "$pathSandbox"
+        mkdir proc sys dev
 
-            # Run root script
-            ${lib.optionalString (runAsRoot != null) ''
-              mkdir -p ./${builtins.storeDir}
-              mount --rbind "${builtins.storeDir}" ./${builtins.storeDir}
-              unshare -imnpuf --mount-proc chroot ./ ${runAsRootFile}
-              umount -R ./${builtins.storeDir}
-            ''}
+        ${lib.optionalString (runAsRoot != "") ''
+          # Run root script
+          mkdir -p ./${builtins.storeDir}
+          mount --rbind ${builtins.storeDir} ./${builtins.storeDir}
+          unshare -imnpuf --mount-proc chroot ./ ${runAsRootFile}
+          umount -R ./${builtins.storeDir}
+        ''}
 
-            if grep "^substitut"
+        # Build /bin and copy across closure
+        mkdir -p bin ./${builtins.storeDir}
+        for f in $(cat ${layerClosure}) ; do
+          cp -r $f ./$f
+        done
 
-            # Build /bin and copy across closure
-            mkdir -p bin ./${builtins.storeDir}
-            for f in $(cat $layerClosure) ; do
-              cp -ar $f ./$f
-            done
+        for c in ${lib.escapeShellArgs (map (s: "${s}") contents)} ; do
+          for f in $c/bin/* ; do
+            if [ ! -e bin/$(basename $f) ] ; then
+              ln -s $f bin/
+            fi
+          done
+        done
 
-            for c in ${toString contents} ; do
-              for f in $c/bin/* ; do
-                if [ ! -e bin/$(basename $f) ] ; then
-                  ln -s $f bin/
-                fi
-              done
-            done
+        # Create runScript and link shell
+        if [ ! -e bin/sh ]; then
+          ln -s ${runtimeShell} bin/sh
+        fi
+        mkdir -p .singularity.d
+        ln -s ${runScriptFile} .singularity.d/runscript
 
-            # Create runScript and link shell
-            if [ ! -e bin/sh ]; then
-              ln -s ${runtimeShell} bin/sh
-            fi
-            mkdir -p .singularity.d
-            ln -s ${runScriptFile} .singularity.d/runscript
+        # Fill out .singularity.d
+        mkdir -p .singularity.d/env
+        touch .singularity.d/env/94-appsbase.sh
+      '';
+    in
+    runCommand "${projectName}-sandbox-${name}"
+      {
+        passthru = {
+          inherit
+            buildScriptBin
+            layerClosure
+            projectName
+            runAsRoot
+            runScript
+            ;
+        };
+      }
+      ''
+        runHook preImageBuild
+        mkdir -p "$out"
+        "${lib.getExe buildScriptBin}" "$out"
+        runHook postImageBuild
+      '';
 
-            # Fill out .singularity.d
-            mkdir -p .singularity.d/env
-            touch .singularity.d/env/94-appsbase.sh
+  buildImageFromSandbox =
+    {
+      name,
+      sandbox ? self.buildSandboxFromContents (
+        builtins.intersectAttrs (lib.functionArgs self.buildSandboxFromContents) args
+        // {
+          name = "${name}-from-contents";
+          projectName = singularity.projectName or "singularity";
+        }
+      ),
+      # Whether to build the sandbox into a temporary path
+      # with sandboxBuildScriptBin
+      # and then build the image frem the temporary sandbox,
+      # or to build the image directly from `"${sandbox}"`
+      fromBuildScriptBin ? (sandbox ? buildScriptBin),
+      singularity ? sandbox.singularity or defaultSingularity,
+      # Placeholders for buildSandboxFromContents arguments
+      contents ? null,
+      runScript ? null,
+      runAsRoot ? null,
+      executableFlags ? null,
+      buildImageFlags ? null,
+    }@args:
+    let
+      projectName = singularity.projectName or sandbox.projectName or "singularity";
+      inherit fromBuildScriptBin;
+      buildScriptBin = writeShellScriptBin "build-image" ''
+        if [ "$#" -lt 1 ]; then
+          echo "Expect IMAGE_PATH" >&2
+          exit 1
+        fi
+        pathSIF="$1"
+        shift
+          ${
+            if fromBuildScriptBin then
+              ''
+                pathSandbox="$(mktemp -t -d sandbox_XXXXXX)"
+                trap "rm -rf \"$pathSandbox\"" EXIT INT
+                ${lib.escapeShellArg (lib.getExe sandbox.buildScriptBin)} "$pathSandbox"
+              ''
+            else
+              ''
+                pathSandbox=${lib.escapeShellArg "${sandbox}"}
+              ''
+          }
+          ${projectName} build "$pathSIF" "$pathSandbox"
+      '';
+    in
+    runCommand "${projectName}-image-${name}.sif"
+      {
+        buildInputs = [
+          singularity
+          util-linux
+        ];
+        passthru = sandbox.passthru or { } // {
+          inherit
+            buildScriptBin
+            fromBuildScriptBin
+            sandbox
+            singularity
+            projectName
+            ;
+        };
+      }
+      ''
+        runHook preImageBuild
+        ${lib.escapeShellArg "${lib.getExe buildScriptBin}"} "$out"
+        runHook postImageBuild
+      '';
 
-            cd ..
-            mkdir -p /var/lib/${projectName}/mnt/session
+  buildImageInLinuxVM =
+    {
+      diskSize ? 1024,
+      memSize ? 512,
+      preHookName ? "preImageBuild",
+      postHookName ? "postImageBuild",
+      # Note: Sylabs SingularityCE requires loop device to run images,
+      # which is not available in the Nix build sandbox.
+      supportImageRunning ? false,
+      # For image running support
+      localtime ? "UTC",
+    }:
+    drv:
+    vmTools.runInLinuxVM (
+      drv.overrideAttrs (
+        finalAttrs: previousAttrs:
+        {
+          inherit supportImageRunning;
+          nativeBuildInputs = previousAttrs.nativeBuildInputs or [ ] ++ [
+            e2fsprogs
+            util-linux
+          ];
+          preVM = vmTools.createEmptyImage {
+            size = diskSize;
+            fullName = "${finalAttrs.projectName}-run-disk";
+          };
+          projectName =
+            previousAttrs.projectName or drv.projectName or drv.singularity.projectName
+              or (throw "projectName not specified");
+          externalLocalStateDir =
+            previousAttrs.externalLocalStateDir or drv.singularity.externalLocalStateDir or "/var/lib";
+          ${preHookName} = ''
+            rm -rf $out
+            mkdir disk
+            mkfs -t ext4 -b 4096 /dev/${vmTools.hd}
+            mount /dev/${vmTools.hd} disk
+            if [[ -n "''${externalLocalStateDir-}" ]]; then
+              mkdir -p "$externalLocalStateDir/$projectName/mnt/session"
+            fi
             echo "root:x:0:0:System administrator:/root:/bin/sh" > /etc/passwd
             echo > /etc/resolv.conf
-            TMPDIR=$(pwd -P) ${projectName} build $out ./img
-          ''
-      );
-    in
-    result;
-}
+            TMPDIR="$(realpath disk)"; export TMPDIR
+            if (( supportImageRunning )); then
+              echo "root:x:0:"  > /etc/group
+              echo "$localtime" > /etc/localtime
+              mkdir -p /var/tmp
+            fi
+            cd disk
+          '';
+          passthru = {
+            unprivileged-package = drv;
+          };
+        }
+        // lib.optionalAttrs supportImageRunning { inherit localtime; }
+      )
+    );
+
+  runImageInLinuxVM = lib.setFunctionArgs (
+    {
+      preHookName ? "preImageRun",
+      postHookName ? "postImageRun",
+      ...
+    }@args:
+    self.buildImageInLinuxVM (
+      args
+      // {
+        inherit preHookName postHookName;
+        supportImageRunning = true;
+      }
+    )
+  ) (removeAttrs (lib.functionArgs self.buildImageInLinuxVM) [ "supportImageRunning" ]);
+
+  buildImage =
+    {
+      name,
+      contents ? [ ],
+      diskSize ? 1024,
+      runScript ? "#!${stdenv.shell}\nexec /bin/sh",
+      runAsRoot ? "",
+      memSize ? 1024,
+      singularity ? defaultSingularity,
+    }:
+    self.buildImageInLinuxVM { inherit diskSize memSize; } (
+      self.buildImageFromSandbox {
+        inherit
+          name
+          contents
+          runScript
+          runAsRoot
+          singularity
+          ;
+      }
+    );
+})
