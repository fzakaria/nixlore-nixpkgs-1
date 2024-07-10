From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Improve deno build scripts
Date: Wed, 10 Jul 2024 02:53:48 +0000
Message-ID: <326003.patch.4cd6553f8602@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003/commits/4cd6553f860233b9328d6d5459c1522412e38309
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/buildDenoApplication.nix             | 289 +++++++++++-------
 pkgs/build-support/deno/fetchDenoDeps.nix     | 185 ++++++-----
 2 files changed, 298 insertions(+), 176 deletions(-)

diff --git a/pkgs/build-support/deno/buildDenoApplication.nix b/pkgs/build-support/deno/buildDenoApplication.nix
index c9ca8acc7ed5..e116ec450e20 100644
--- a/pkgs/build-support/deno/buildDenoApplication.nix
+++ b/pkgs/build-support/deno/buildDenoApplication.nix
@@ -8,6 +8,7 @@
   glibc,
   stdenv,
   fetchurl,
+  deno,
 }@topLevelArgs:
 {
   # Name of the package
@@ -37,12 +38,12 @@
 
   # Configuration for finding the main script and the config file 
   # The main script you would run with `deno run`
-  script,
+  mainScript,
   # The deno.json config file. 
   # TODO: Add support for deno.jsonc and allow for projects without deno.json
-  denoJson ? null,
+  denoJson ? "",
   # Customize the deno lockfile location
-  denoLock ? null,
+  denoLock ? "",
   # TODO: Allow projects with custom vendored dependencies
 
   # Configuration for how the application should be run
@@ -235,7 +236,7 @@ let
     args
     // {
       src = src;
-      script = script;
+      mainScript = mainScript;
       outputHash = denoDepsHash;
     }
   );
@@ -270,113 +271,195 @@ let
 in
 # deps;
 stdenvNoCC.mkDerivation (
-  args
-  // {
-    nativeBuildInputs =
-      [ deno ]
-      ++ (
-        if compile then
-          [
-            unzip
-            xxd
-            util-linux
-            glibc
-          ]
-        else
-          [ ]
-      )
-      ++ (if args ? nativeBuildInputs then args.nativeBuildInputs else [ ]);
+  finalAttrs:
+  (
+    args
+    // {
+      nativeBuildInputs =
+        [ deno ]
+        ++ (
+          if compile then
+            [
+              unzip
+              xxd
+              util-linux
+              glibc
+            ]
+          else
+            [ ]
+        )
+        ++ (if args ? nativeBuildInputs then args.nativeBuildInputs else [ ]);
 
-    buildPhase = ''
-      if test -z '${script}' ; then
-        echo "error: You need to specify a script. It is probably something like 'main.ts'"
-        echo "fix: Adjust you nix code to pass a main file."
-        exit 1
-      fi
+      denoJson = denoJson;
+      denoLock = denoLock;
+      mainScript = mainScript;
+      denoDeps = deps;
+      denoRuntime = denoRuntime;
+      executableName = executableName;
 
-      if ! test -f '${script}' ; then
-        echo "error: The script '${script}' for your application does not exist."
-        echo "fix: Run 'echo \"console.log(\\\"Hello world!\\\")\" > ${script}' to create it."
-        exit 1
-      fi
+      buildPhase = ''
+        if test -z "$mainScript" ; then
+          echo "error: You need to specify a deno main script. It is probably something like 'main.ts'" >&2
+          echo "fix: Adjust you nix code to pass a main script as script." >&2
+          exit 1
+        fi
+        if ! test -f "$mainScript" ; then
+          echo "error: The script '$mainScript' for your application does not exist." >&2
+          echo "fix: Run 'echo \"console.log(\\\"Hello world!\\\")\" > $mainScript' to create it." >&2
+          exit 1
+        fi
 
-      if ! test -f "${denoJson}" ; then
-        if test "${denoJson}" = "deno.json" ; then
-          echo "error: There is no deno config file in your project. For now we need every project to have a config file."
-          echo "fix: Run 'deno init' to create it."
-        else
-          echo "error: The deno config file at '${denoJson}' you specified does not exist."
-          echo "fix: Create '${denoJson}'."
+        SCRIPT_DIR="$(dirname "$mainScript")"
+
+        # Resolve the deno json file. We need it to resolve the lockfile
+        if test -n "$denoJson" ; then
+          if ! test -f "$denoJson" ; then
+            if test "$denoJson" = "deno.json" ; then
+              echo "error: There is no deno config file in your project, but you explicitly specified '$denoJson'." >&2
+              echo "fix: Run 'deno init' to create it." >&2
+              echo "fix: Or remove the denoJson attribute from your nix code to use the default or none." >&2
+            else
+              echo "error: The deno config file at '$denoJson' you specified does not exist." >&2
+              echo "fix: Create '$denoJson'." >&2
+              echo "fix: Or remove the denoJson attribute from your nix code to use the default or none." >&2
+            fi
+            exit 1
+          fi
+        fi
+        # If the deno json file is not set, we try the default locations
+        implicitDenoJson="$denoJson"
+        if test -z "$implicitDenoJson" ; then
+          if test -f "$SCRIPT_DIR/$deno.json" ; then
+            implicitDenoJson="$(realpath -s --relative-to . "$SCRIPT_DIR/deno.json")"
+          elif test -f "$SCRIPT_DIR/deno.jsonc" ; then
+            implicitDenoJson="$(realpath -s --relative-to . "$SCRIPT_DIR/deno.jsonc")"
+          fi
         fi
-        exit 1
-      fi
 
-      if test -e "./vendor" || test -e "./node_modules" ; then
-        ls -a
-        echo "error: It looks like your project already contains some vendored dependencies. Good job, nice reproducibility. However buildDenoApplication doesnt support it for now." >&2
-        echo "fix: Add support for vendored dependencies to buildDenoApplication and submit a patch" >&2
-        echo "fix: Or just remove ./vendor and ./node_modules" >&2
-        exit 1
-      fi
+        # If a deno json is to be used, implicitDenoJson is set at this point
+        # If it is set, the file is guaranteed to exist
 
-      BUILD_DIR=$(mktemp -d)
-      ln -s ${deps}/node_modules $BUILD_DIR/node_modules
-      ln -s ${deps}/vendor $BUILD_DIR/vendor
-      for file in $(find $src -maxdepth 1 -mindepth 1 -printf "%P\n") ; do
-        ln -s $src/$file $BUILD_DIR/$file
-      done
-    '';
 
-    installPhase =
-      if compile then
-        ''
-          cd $BUILD_DIR
-          export DENO_DIR="$(mktemp -d)"
-          ln -s ${deps}/deno/npm "$DENO_DIR"
-          mkdir -p $DENO_DIR/dl/release/v${deno.version}
-          ln -s ${denoRuntime} $DENO_DIR/dl/release/v${deno.version}/denort-x86_64-unknown-linux-gnu.zip
+        if test -n "$denoLock" ; then
+          if ! test -f "$denoLock" ; then
+            echo "error: The deno lock file at '$denoLock' you explicitly requested does not exist." >&2
+            echo "fix: Create '$denoLock'." >&2
+            echo "fix: Or remove the denoLock attribute from your nix code to use the default one." >&2
+            exit 1
+          fi
+        fi
+        implicitDenoLock="$denoLock"
+        # If the lockfile is not set, try to read its path from the deno json file
+        if test -z "$implicitDenoLock" ; then
+          if test -n "$implicitDenoJson" ; then
+            implicitDenoLock="$(jq -r '.lock' "$implicitDenoJson" | sed 's/^null//')"
+            if ! test -f "$implicitDenoLock" ; then
+              echo "error: The deno lock file at '$implicitDenoLock' that was specified in '$implicitDenoJson' does not exist." >&2
+              echo "fix: Run 'deno cache -c \"$implicitDenoJson\" $mainScript' to create it." >&2
+              exit 1
+            fi
+          fi
+        fi
+        # If the lockfile is still not set, try the default location
+        if test -z "$implicitDenoLock" ; then
+          if test -f "$SCRIPT_DIR/deno.lock" ; then
+            implicitDenoLock="$(realpath -s --relative-to . "$SCRIPT_DIR/deno.lock")"
+          fi
+        fi
+        if test -z "$implicitDenoLock" ; then
+          echo "error: There is no deno lock file in your project." >&2
+          echo "fix: Run 'deno cache $mainScript' to create it." >&2
+          exit 1
+        fi
 
-          export DENO_NO_UPDATE_CHECK=true
-          export DENO_NO_PACKAGE_JSON=true
-          export DENO_JOBS=1
-          deno compile --cached-only --vendor=true --node-modules-dir=true -c ${denoJson} -o $out/bin/${executableName} -A ${script}
-        ''
-      else
-        ''
-          mkdir -p $out
-          mv $BUILD_DIR $out/module
+        # implicitDenoJson is always set to an existing file at this point, or to an empty string if it is not used
+        # implicitDenoLock is always set to an existing file at this point
 
-          mkdir -p $out/bin
-          cat << EOF > $out/bin/${executableName}
-          #!/usr/bin/env bash
-          ${
-            if writableDenoDirectory then
-              ''
-                export DENO_DIR="\$(mktemp -td ${executableName}-XXXXXX)"
-                ln -s ${deps}/deno/npm "\$DENO_DIR"
-              ''
-            else
-              ''
-                export DENO_DIR="${deps}/deno"
-              ''
-          }
-          export DENO_NO_UPDATE_CHECK=true
-          export DENO_NO_PACKAGE_JSON=true
-          export DENO_JOBS=1
-          exec ${lib.getExe deno} run --cached-only --vendor=true --node-modules-dir=true -c $out/module/${denoJson} -A $out/module/${script} "\$@"
-          EOF
-          chmod a+x $out/bin/${executableName}
-        '';
+        export DENO_FLAGS=""
+        if test -n "$implicitDenoJson" ; then
+          DENO_FLAGS+="-c $implicitDenoJson "
+        fi
+        DENO_FLAGS+="--lock $implicitDenoLock "
+
+        if test -e "$src/vendor" || test -e "$src/node_modules" ; then
+          ls -a
+          echo "error: It looks like your project already contains some vendored dependencies. Good job, nice reproducibility. However buildDenoApplication doesnt support it for now." >&2
+          echo "fix: Add support for vendored dependencies to buildDenoApplication and submit a patch" >&2
+          echo "fix: Or just remove ./vendor and ./node_modules" >&2
+          exit 1
+        fi
+
+        BUILD_DIR=$(mktemp -d)
+        for file in $(find $src -maxdepth 1 -mindepth 1 -printf "%P\n") ; do
+          ln -s $src/$file $BUILD_DIR/$file
+        done
+        ln -s $denoDeps/node_modules $BUILD_DIR/node_modules
+        ln -s $denoDeps/vendor $BUILD_DIR/vendor
+      '';
 
-    fixupPhase =
-      if compile then
-        ''
-          # The last 40 bytes of the file have to be the d3n0l4nd trailer
-          TRAILER=$(tail -c 40 $out/bin/${executableName} | hexdump -v -e '1/1 "%02x "')
-          patchelf --set-interpreter "$(cat ${stdenv.cc}/nix-support/dynamic-linker)" $out/bin/${executableName}
-          echo "$TRAILER" | xxd -r -p >>"$out/bin/${executableName}"
-        ''
-      else
-        null;
-  }
+      installPhase =
+        if compile then
+          ''
+            cd $BUILD_DIR
+            export DENO_DIR="$(mktemp -d)"
+            ln -s $denoDeps/deno_dir/npm "$DENO_DIR"
+            mkdir -p $DENO_DIR/dl/release/v${deno.version}
+            ln -s $denoRuntime $DENO_DIR/dl/release/v${deno.version}/denort-x86_64-unknown-linux-gnu.zip
+
+            export DENO_NO_UPDATE_CHECK=true
+            export DENO_NO_PACKAGE_JSON=true
+            export DENO_JOBS=1
+            pwd
+            ls -a $denoDeps
+
+            echo $denoDeps
+            cat deno.lock
+            deno compile --cached-only --vendor=true --node-modules-dir=true $DENO_FLAGS -o "$out/bin/$executableName" "$mainScript"
+          ''
+        else
+          ''
+            mkdir -p $out
+            mv $BUILD_DIR $out/module
+
+            mkdir -p $out/bin
+            DENO_FLAGS=""
+            if test -n "$implicitDenoJson" ; then
+              DENO_FLAGS+="-c $out/module/$implicitDenoJson "
+            fi
+            DENO_FLAGS+="--lock $out/module/$implicitDenoLock "
+
+            cat << EOF > $out/bin/$executableName
+            #!/usr/bin/env bash
+            ${
+              if writableDenoDirectory then
+                ''
+                  export DENO_DIR="\$(mktemp -td "$executableName-XXXXXX")"
+                  ln -s $denoDeps/deno_dir/* "\$DENO_DIR"
+                ''
+              else
+                ''
+                  export DENO_DIR="$denoDeps/deno_dir"
+                ''
+            }
+            export DENO_NO_UPDATE_CHECK=true
+            export DENO_NO_PACKAGE_JSON=true
+            export DENO_JOBS=1
+
+            exec ${lib.getExe deno} run --cached-only --vendor=true --node-modules-dir=true $DENO_FLAGS $out/module/$mainScript "\$@"
+            EOF
+            chmod a+x $out/bin/$executableName
+          '';
+
+      fixupPhase =
+        if compile then
+          ''
+            # The last 40 bytes of the file have to be the d3n0l4nd trailer
+            TRAILER=$(tail -c 40 $out/bin/$executableName | hexdump -v -e '1/1 "%02x "')
+            patchelf --set-interpreter "$(cat ${stdenv.cc}/nix-support/dynamic-linker)" $out/bin/$executableName
+            echo "$TRAILER" | xxd -r -p >>"$out/bin/$executableName"
+          ''
+        else
+          null;
+    }
+  )
 )
diff --git a/pkgs/build-support/deno/fetchDenoDeps.nix b/pkgs/build-support/deno/fetchDenoDeps.nix
index ffc396c21282..aea11795ec58 100644
--- a/pkgs/build-support/deno/fetchDenoDeps.nix
+++ b/pkgs/build-support/deno/fetchDenoDeps.nix
@@ -14,11 +14,11 @@
 
   # Configuration for finding the main script and the config file 
   # The main script. Used with `deno cache` to fetch dependencies.
-  script,
+  mainScript ? "",
   # The deno.json config file. Leave unset to use denos default behavior (search for deno.json and deno.jsonc next to the script)
-  denoJson ? null,
+  denoJson ? "",
   # Customize the deno lockfile location.  Leave unset to use denos default behavior (search for deno.lock next to the script)
-  denoLock ? null,
+  denoLock ? "",
   ...
 }@args:
 stdenvNoCC.mkDerivation (
@@ -26,10 +26,17 @@ stdenvNoCC.mkDerivation (
   (
     args
     // {
-      denoJsonFile = denoJson;
-      denoLockFile = denoLock;
-      denoJsonFlag = if denoJson != null then "-c ${denoJson}" else "";
-      denoLockFlag = if denoLock != null then "--lock ${denoLock}" else "";
+      pname = if args ? pname && args.pname != null then "${args.pname}-deno-deps" else "deno-deps";
+      name =
+        if args ? name && args.name != null then
+          "${args.name}-deno-deps"
+        else
+          "${finalAttrs.pname}-${finalAttrs.version}";
+
+      denoJson = denoJson;
+      denoLock = denoLock;
+      mainScript = mainScript;
+
       nativeBuildInputs = [
         deno
         jq
@@ -40,59 +47,93 @@ stdenvNoCC.mkDerivation (
       buildPhase = ''
         ERROR_OCCURRED=false
 
-        export DENO_DIR="$(mktemp -d)"
-        export DENO_NO_UPDATE_CHECK=true
-        export DENO_NO_PACKAGE_JSON=true
-        export DENO_JOBS=1
+        if test -z "$mainScript" ; then
+          echo "error: You need to specify a deno main script. It is probably something like 'main.ts'" >&2
+          echo "fix: Adjust you nix code to pass a main script as script." >&2
+          exit 1
+        fi
+        if ! test -f "$mainScript" ; then
+          echo "error: The script '$mainScript' for your application does not exist." >&2
+          echo "fix: Run 'echo \"console.log(\\\"Hello world!\\\")\" > $mainScript' to create it." >&2
+          exit 1
+        fi
 
-        if test -z '${script}' ; then
-          echo "error: You need to specify a script. It is probably something like 'main.ts'"
-          echo "fix: Adjust you nix code to pass a main file."
+        SCRIPT_DIR="$(dirname "$mainScript")"
+
+        # Resolve the deno json file. We need it to resolve the lockfile
+        if test -n "$denoJson" ; then
+          if ! test -f "$denoJson" ; then
+            if test "$denoJson" = "deno.json" ; then
+              echo "error: There is no deno config file in your project, but you explicitly specified '$denoJson'." >&2
+              echo "fix: Run 'deno init' to create it." >&2
+              echo "fix: Or remove the denoJson attribute from your nix code to use the default or none." >&2
+            else
+              echo "error: The deno config file at '$denoJson' you specified does not exist." >&2
+              echo "fix: Create '$denoJson'." >&2
+              echo "fix: Or remove the denoJson attribute from your nix code to use the default or none." >&2
+            fi
+            exit 1
+          fi
+        fi
+        # If the deno json file is not set, we try the default locations
+        implicitDenoJson="$denoJson"
+        if test -z "$implicitDenoJson" ; then
+          if test -f "$SCRIPT_DIR/$deno.json" ; then
+            implicitDenoJson="$(realpath -s --relative-to . "$SCRIPT_DIR/deno.json")"
+          elif test -f "$SCRIPT_DIR/deno.jsonc" ; then
+            implicitDenoJson="$(realpath -s --relative-to . "$SCRIPT_DIR/deno.jsonc")"
+          fi
+        fi
+
+        # If a deno json is to be used, implicitDenoJson is set at this point
+        # If it is set, the file is guaranteed to exist
+
+
+        if test -n "$denoLock" ; then
+          if ! test -f "$denoLock" ; then
+            echo "error: The deno lock file at '$denoLock' you explicitly requested does not exist." >&2
+            echo "fix: Create '$denoLock'." >&2
+            echo "fix: Or remove the denoLock attribute from your nix code to use the default one." >&2
+            exit 1
+          fi
+        fi
+        implicitDenoLock="$denoLock"
+        # If the lockfile is not set, try to read its path from the deno json file
+        if test -z "$implicitDenoLock" ; then
+          if test -n "$implicitDenoJson" ; then
+            implicitDenoLock="$(jq -r '.lock' "$implicitDenoJson" | sed 's/^null//')"
+            if ! test -f "$implicitDenoLock" ; then
+              echo "error: The deno lock file at '$implicitDenoLock' that was specified in '$implicitDenoJson' does not exist." >&2
+              echo "fix: Run 'deno cache -c \"$implicitDenoJson\" $mainScript' to create it." >&2
+              exit 1
+            fi
+          fi
+        fi
+        # If the lockfile is still not set, try the default location
+        if test -z "$implicitDenoLock" ; then
+          if test -f "$SCRIPT_DIR/deno.lock" ; then
+            implicitDenoLock="$(realpath -s --relative-to . "$SCRIPT_DIR/deno.lock")"
+          fi
+        fi
+        if test -z "$implicitDenoLock" ; then
+          echo "error: There is no deno lock file in your project." >&2
+          echo "fix: Run 'deno cache $mainScript' to create it." >&2
           exit 1
         fi
 
-        if ! test -f '${script}' ; then
-          echo "error: The script '${script}' for your application does not exist."
-          echo "fix: Run 'echo \"console.log(\\\"Hello world!\\\")\" > ${script}' to create it."
-          ERROR_OCCURRED=true
+        # implicitDenoJson is always set to an existing file at this point, or to an empty string if it is not used
+        # implicitDenoLock is always set to an existing file at this point
+
+        DENO_FLAGS=""
+        if test -n "$implicitDenoJson" ; then
+          DENO_FLAGS+="-c $implicitDenoJson "
         fi
+        DENO_FLAGS+="--lock $implicitDenoLock "
 
-        ${
-          if finalAttrs.denoJsonFile == null then
-            ""
-          else
-            ''
-              if ! test -f "${denoJson}" ; then
-                if test "${denoJson}" = "deno.json" ; then
-                  echo "error: There is no deno config file in your project. For now we need every project to have a config file."
-                  echo "fix: Run 'deno init' to create it."
-                else
-                  echo "error: The deno config file at '${denoJson}' you specified does not exist."
-                  echo "fix: Create '${denoJson}'."
-                fi
-                ERROR_OCCURRED=true
-              fi
-            ''
-        }
-        ${
-          if finalAttrs.denoLockFile == null then
-            ''
-              LOCKFILE="deno.lock"
-            ''
-          else
-            ''
-              LOCKFILE="$((jq -r '.lock' '${denoJson}' || true) | sed -E 's/^(null)?$/deno.lock/')"
-              if test -z "$LOCKFILE" ; then
-                LOCKFILE="deno.lock"
-              fi
-
-              if ! test -f "$LOCKFILE" ; then
-                echo "error: Your lockfile '$LOCKFILE' does not seem to exist."
-                echo "fix: Run 'deno run --reload ${script}' to create it."
-                ERROR_OCCURRED=true
-              fi
-            ''
-        }
+        export DENO_DIR="$(mktemp -d)"
+        export DENO_NO_UPDATE_CHECK=true
+        export DENO_NO_PACKAGE_JSON=true
+        export DENO_JOBS=1
 
         mkdir node_modules
         mkdir vendor
@@ -102,13 +143,21 @@ stdenvNoCC.mkDerivation (
           exit 1
         fi
 
-        export LOCKFILE_HASH=$(sha256sum "$LOCKFILE" | cut -d' ' -f1)
+        export LOCKFILE_HASH=$(sha256sum "$implicitDenoLock" | cut -d' ' -f1)
 
         # This fun dance, makes the cache command run twice, because the DENO_DIR is not reproducible otherwise
-        deno cache ${finalAttrs.denoJsonFlag} ${finalAttrs.denoLockFlag} --vendor=true --node-modules-dir=true ${script}
+        deno cache $DENO_FLAGS --vendor --node-modules-dir "$mainScript"
         rm -rf deno
         mkdir deno
-        deno cache ${finalAttrs.denoJsonFlag} ${finalAttrs.denoLockFlag} --vendor=true --node-modules-dir=true ${script}
+        deno cache $DENO_FLAGS --vendor --node-modules-dir "$mainScript"
+
+        LOCKFILE_HASH_AFTER=$(sha256sum "$implicitDenoLock" | cut -d' ' -f1)
+
+        if test "$LOCKFILE_HASH" != "$LOCKFILE_HASH_AFTER" ; then
+          echo "error: Your lockfile changed while running 'deno cache $mainScript'. We cant do reproducible builds this way. You probably have unlocked imports somewhere in your code. To fix this run 'deno cache $mainScript' and commit the changed lockfile." >&2
+          echo "fix: Run 'deno cache $mainScript' and commit the changed lockfile." >&2
+          ERROR_OCCURRED=true
+        fi
 
         # These two files are not always reproducible and also not required
         rm node_modules/.deno/.deno.lock.poll || true
@@ -119,10 +168,12 @@ stdenvNoCC.mkDerivation (
         # rm node_modules/.deno/.setup-cache.bin || true
 
         # Make the symlinks in node_modules relative
-        for link in $(find node_modules -type l | sort) ; do
+        for link in $(find . -type l | sort) ; do
           ln --force --symbolic --no-dereference --relative "$(readlink --canonicalize "$link")" "$link"
         done
 
+        # Sort the keys in the manifest file
+        # TODO: Fix upstream
         if test -f vendor/manifest.json ; then
           jq -S '.' "vendor/manifest.json" > "vendor/manifest.json.tmp"
           mv "vendor/manifest.json.tmp" "vendor/manifest.json"
@@ -135,24 +186,11 @@ stdenvNoCC.mkDerivation (
         for file in $(find $OLD_DENO_DIR/npm -type f -name 'registry.json' | sed "s|^$OLD_DENO_DIR||g" | sort) ; do
           target_file="$DENO_DIR/$file"
           mkdir -p "$(dirname "$target_file")"
-          # There should only be registry.json files here
-          # echo '###############################################################################'
-          # echo $file
-          # cat $file
 
           jq -Sc '.' "$OLD_DENO_DIR/$file" > "$target_file"
           # jq -S '.versions = ( .versions | with_entries( select(.key == ("5.1.0", "other")) ) )'
         done
 
-
-        LOCKFILE_HASH_AFTER=$(sha256sum "$LOCKFILE" | cut -d' ' -f1)
-
-        if test "$LOCKFILE_HASH" != "$LOCKFILE_HASH_AFTER" ; then
-          echo "error: Your lockfile changed while running 'deno cache ${script}'. We cant do reproducible builds this way. You probably have unlocked imports somewhere in your code. To fix this run 'deno cache ${script}' and commit the changed lockfile." >&2
-          echo "fix: Run 'deno cache ${script}' and commit the changed lockfile." >&2
-          ERROR_OCCURRED=true
-        fi
-
         if test -f vendor/manifest.json ; then
           for import in $(cat vendor/manifest.json | jq -r '.modules | keys[]') ; do
             warning="$(cat vendor/manifest.json | jq -r '.modules["'"$import"'"].headers["x-deno-warning"]' || true)"
@@ -183,8 +221,9 @@ stdenvNoCC.mkDerivation (
         # Place lockfile hash in out
         echo "$LOCKFILE_HASH" | cut -d' ' -f1 > $out/lockfile.hash
 
-        # Place the deno version in out
-        echo "${deno.version}" > $out/deno.version
+        # Place some infos about the build in out
+        deno -v > $out/deno.info
+        echo ${stdenvNoCC.targetPlatform.system} > $out/system.info
 
         # Place the denodir in out 
         mv $DENO_DIR $out/deno_dir
