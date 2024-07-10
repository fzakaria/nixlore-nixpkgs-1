From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Finish first version of buildDenoApplication
Date: Wed, 10 Jul 2024 02:53:46 +0000
Message-ID: <326003.patch.370ef974835d@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003/commits/370ef974835d8d0c642b45ae7fbf99bfbf4acd5a
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/buildDenoApplication.nix             | 172 +++++++++++++++++-
 pkgs/build-support/deno/fetchDenoDeps.nix     |  83 ++++++---
 2 files changed, 224 insertions(+), 31 deletions(-)

diff --git a/pkgs/build-support/deno/buildDenoApplication.nix b/pkgs/build-support/deno/buildDenoApplication.nix
index 2b03197005f7..c9ca8acc7ed5 100644
--- a/pkgs/build-support/deno/buildDenoApplication.nix
+++ b/pkgs/build-support/deno/buildDenoApplication.nix
@@ -2,6 +2,12 @@
   lib,
   stdenvNoCC,
   fetchDenoDeps,
+  unzip,
+  xxd,
+  util-linux,
+  glibc,
+  stdenv,
+  fetchurl,
 }@topLevelArgs:
 {
   # Name of the package
@@ -34,7 +40,7 @@
   script,
   # The deno.json config file. 
   # TODO: Add support for deno.jsonc and allow for projects without deno.json
-  denoJson ? "deno.json",
+  denoJson ? null,
   # Customize the deno lockfile location
   denoLock ? null,
   # TODO: Allow projects with custom vendored dependencies
@@ -67,6 +73,18 @@
   # TODO: idk if deno even supports something like parallel building
   enableParallelBuilding ? false,
 
+  #   src,
+  #   script,
+  #   depsHash ? "",
+  #   denoJson ? "deno.json",
+  #   # Create a temporary directory, where deno can cache some things. Stops deno from whining about not being able to write to the deno directory.
+  #   # Not used if compile is true.
+  #   writableDenoDirectory ? true,
+  #   # Just produce a single binary, instead of a whole directory.
+  #   compile ? false,
+  #   ...
+  # }@args:
+
   # References used:
   # pkgs/build-support/rust/build-rust-package/default.nix
   # pkgs/build-support/node/build-npm-package/default.nix
@@ -211,4 +229,154 @@
   # buildAndTestSubdir ? null,
   ...
 }@args:
-stdenvNoCC.mkDerivation { }
+let
+  # TODO: Add missing arguments
+  deps = fetchDenoDeps (
+    args
+    // {
+      src = src;
+      script = script;
+      outputHash = denoDepsHash;
+    }
+  );
+  executableName = if args ? meta.mainProgram then args.meta.mainProgram else args.pname;
+  denoRuntimeTable = {
+    "1.44.4" = {
+      x86_64-linux = {
+        url = "https://dl.deno.land/release/v1.44.4/denort-x86_64-unknown-linux-gnu.zip";
+        hash = "sha256-KdTDshZ5G2f07IaOerSpv6/rNhLTOejADgLW9LOXtYU=";
+      };
+      aarch64-linux = {
+        url = "https://dl.deno.land/release/v1.44.4/denort-aarch64-unknown-linux-gnu.zip";
+        hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      };
+    };
+  };
+  architectureToDenoRuntimeZip = {
+    x86_64-linux = "denort-x86_64-unknown-linux-gnu.zip";
+    aarch64-linux = "denort-aarch64-unknown-linux-gnu.zip";
+  };
+  denoRuntimeUrl =
+    if denoRuntimeTable ? ${deno.version}.${stdenvNoCC.targetPlatform.system} then
+      denoRuntimeTable.${deno.version}.${stdenvNoCC.targetPlatform.system}
+    else
+      {
+        url = "https://dl.deno.land/release/v${deno.version}/${
+          architectureToDenoRuntimeZip.${stdenvNoCC.targetPlatform.system}
+        }";
+        hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+      };
+  denoRuntime = fetchurl denoRuntimeUrl;
+in
+# deps;
+stdenvNoCC.mkDerivation (
+  args
+  // {
+    nativeBuildInputs =
+      [ deno ]
+      ++ (
+        if compile then
+          [
+            unzip
+            xxd
+            util-linux
+            glibc
+          ]
+        else
+          [ ]
+      )
+      ++ (if args ? nativeBuildInputs then args.nativeBuildInputs else [ ]);
+
+    buildPhase = ''
+      if test -z '${script}' ; then
+        echo "error: You need to specify a script. It is probably something like 'main.ts'"
+        echo "fix: Adjust you nix code to pass a main file."
+        exit 1
+      fi
+
+      if ! test -f '${script}' ; then
+        echo "error: The script '${script}' for your application does not exist."
+        echo "fix: Run 'echo \"console.log(\\\"Hello world!\\\")\" > ${script}' to create it."
+        exit 1
+      fi
+
+      if ! test -f "${denoJson}" ; then
+        if test "${denoJson}" = "deno.json" ; then
+          echo "error: There is no deno config file in your project. For now we need every project to have a config file."
+          echo "fix: Run 'deno init' to create it."
+        else
+          echo "error: The deno config file at '${denoJson}' you specified does not exist."
+          echo "fix: Create '${denoJson}'."
+        fi
+        exit 1
+      fi
+
+      if test -e "./vendor" || test -e "./node_modules" ; then
+        ls -a
+        echo "error: It looks like your project already contains some vendored dependencies. Good job, nice reproducibility. However buildDenoApplication doesnt support it for now." >&2
+        echo "fix: Add support for vendored dependencies to buildDenoApplication and submit a patch" >&2
+        echo "fix: Or just remove ./vendor and ./node_modules" >&2
+        exit 1
+      fi
+
+      BUILD_DIR=$(mktemp -d)
+      ln -s ${deps}/node_modules $BUILD_DIR/node_modules
+      ln -s ${deps}/vendor $BUILD_DIR/vendor
+      for file in $(find $src -maxdepth 1 -mindepth 1 -printf "%P\n") ; do
+        ln -s $src/$file $BUILD_DIR/$file
+      done
+    '';
+
+    installPhase =
+      if compile then
+        ''
+          cd $BUILD_DIR
+          export DENO_DIR="$(mktemp -d)"
+          ln -s ${deps}/deno/npm "$DENO_DIR"
+          mkdir -p $DENO_DIR/dl/release/v${deno.version}
+          ln -s ${denoRuntime} $DENO_DIR/dl/release/v${deno.version}/denort-x86_64-unknown-linux-gnu.zip
+
+          export DENO_NO_UPDATE_CHECK=true
+          export DENO_NO_PACKAGE_JSON=true
+          export DENO_JOBS=1
+          deno compile --cached-only --vendor=true --node-modules-dir=true -c ${denoJson} -o $out/bin/${executableName} -A ${script}
+        ''
+      else
+        ''
+          mkdir -p $out
+          mv $BUILD_DIR $out/module
+
+          mkdir -p $out/bin
+          cat << EOF > $out/bin/${executableName}
+          #!/usr/bin/env bash
+          ${
+            if writableDenoDirectory then
+              ''
+                export DENO_DIR="\$(mktemp -td ${executableName}-XXXXXX)"
+                ln -s ${deps}/deno/npm "\$DENO_DIR"
+              ''
+            else
+              ''
+                export DENO_DIR="${deps}/deno"
+              ''
+          }
+          export DENO_NO_UPDATE_CHECK=true
+          export DENO_NO_PACKAGE_JSON=true
+          export DENO_JOBS=1
+          exec ${lib.getExe deno} run --cached-only --vendor=true --node-modules-dir=true -c $out/module/${denoJson} -A $out/module/${script} "\$@"
+          EOF
+          chmod a+x $out/bin/${executableName}
+        '';
+
+    fixupPhase =
+      if compile then
+        ''
+          # The last 40 bytes of the file have to be the d3n0l4nd trailer
+          TRAILER=$(tail -c 40 $out/bin/${executableName} | hexdump -v -e '1/1 "%02x "')
+          patchelf --set-interpreter "$(cat ${stdenv.cc}/nix-support/dynamic-linker)" $out/bin/${executableName}
+          echo "$TRAILER" | xxd -r -p >>"$out/bin/${executableName}"
+        ''
+      else
+        null;
+  }
+)
diff --git a/pkgs/build-support/deno/fetchDenoDeps.nix b/pkgs/build-support/deno/fetchDenoDeps.nix
index b483e7fb092d..ffc396c21282 100644
--- a/pkgs/build-support/deno/fetchDenoDeps.nix
+++ b/pkgs/build-support/deno/fetchDenoDeps.nix
@@ -26,8 +26,10 @@ stdenvNoCC.mkDerivation (
   (
     args
     // {
-      denoJsonFlag = if denoJson then "-c ${denoJson}" else "";
-      denoLockFlag = if denoLock then "-c ${denoLock}" else "";
+      denoJsonFile = denoJson;
+      denoLockFile = denoLock;
+      denoJsonFlag = if denoJson != null then "-c ${denoJson}" else "";
+      denoLockFlag = if denoLock != null then "--lock ${denoLock}" else "";
       nativeBuildInputs = [
         deno
         jq
@@ -35,7 +37,6 @@ stdenvNoCC.mkDerivation (
         coreutils
       ];
 
-      # run the same build as our main derivation to ensure we capture the correct set of dependencies
       buildPhase = ''
         ERROR_OCCURRED=false
 
@@ -56,31 +57,47 @@ stdenvNoCC.mkDerivation (
           ERROR_OCCURRED=true
         fi
 
-        if ! test -f "${denoJson}" ; then
-          if test "${denoJson}" = "deno.json" ; then
-            echo "error: There is no deno config file in your project. For now we need every project to have a config file."
-            echo "fix: Run 'deno init' to create it."
+        ${
+          if finalAttrs.denoJsonFile == null then
+            ""
           else
-            echo "error: The deno config file at '${denoJson}' you specified does not exist."
-            echo "fix: Create '${denoJson}'."
-          fi
-          ERROR_OCCURRED=true
-        fi
+            ''
+              if ! test -f "${denoJson}" ; then
+                if test "${denoJson}" = "deno.json" ; then
+                  echo "error: There is no deno config file in your project. For now we need every project to have a config file."
+                  echo "fix: Run 'deno init' to create it."
+                else
+                  echo "error: The deno config file at '${denoJson}' you specified does not exist."
+                  echo "fix: Create '${denoJson}'."
+                fi
+                ERROR_OCCURRED=true
+              fi
+            ''
+        }
+        ${
+          if finalAttrs.denoLockFile == null then
+            ''
+              LOCKFILE="deno.lock"
+            ''
+          else
+            ''
+              LOCKFILE="$((jq -r '.lock' '${denoJson}' || true) | sed -E 's/^(null)?$/deno.lock/')"
+              if test -z "$LOCKFILE" ; then
+                LOCKFILE="deno.lock"
+              fi
+
+              if ! test -f "$LOCKFILE" ; then
+                echo "error: Your lockfile '$LOCKFILE' does not seem to exist."
+                echo "fix: Run 'deno run --reload ${script}' to create it."
+                ERROR_OCCURRED=true
+              fi
+            ''
+        }
 
-        LOCKFILE="$((jq -r '.lock' '${denoJson}' || true) | sed -E 's/^(null)?$/deno.lock/')"
-        if test -z "$LOCKFILE" ; then
-          LOCKFILE="deno.lock"
-        fi
         mkdir node_modules
         mkdir vendor
         mkdir deno
 
-        if ! test -f "$LOCKFILE" ; then
-          echo "error: Your lockfile '$LOCKFILE' does not seem to exist."
-          echo "fix: Run 'deno run --reload ${script}' to create it."
-          ERROR_OCCURRED=true
-        fi
-
         if test "$ERROR_OCCURRED" = "true" ; then
           exit 1
         fi
@@ -88,24 +105,29 @@ stdenvNoCC.mkDerivation (
         export LOCKFILE_HASH=$(sha256sum "$LOCKFILE" | cut -d' ' -f1)
 
         # This fun dance, makes the cache command run twice, because the DENO_DIR is not reproducible otherwise
-        deno cache ${finalAttrs.denoJsonFlag} --lock deno.lock --vendor=true --node-modules-dir=true ${script}
+        deno cache ${finalAttrs.denoJsonFlag} ${finalAttrs.denoLockFlag} --vendor=true --node-modules-dir=true ${script}
         rm -rf deno
         mkdir deno
-        deno cache -c ${denoJson} --lock deno.lock --vendor=true --node-modules-dir=true ${script}
+        deno cache ${finalAttrs.denoJsonFlag} ${finalAttrs.denoLockFlag} --vendor=true --node-modules-dir=true ${script}
 
         # These two files are not always reproducible and also not required
-        rm node_modules/.deno/.deno.lock.poll
-        rm node_modules/.deno/.deno.lock
+        rm node_modules/.deno/.deno.lock.poll || true
+        rm node_modules/.deno/.deno.lock || true
 
         # This one is different on every build. There is a open PR to fix this
         # https://github.com/denoland/deno/issues/24479
-        # rm node_modules/.deno/.setup-cache.bin
+        # rm node_modules/.deno/.setup-cache.bin || true
 
         # Make the symlinks in node_modules relative
         for link in $(find node_modules -type l | sort) ; do
           ln --force --symbolic --no-dereference --relative "$(readlink --canonicalize "$link")" "$link"
         done
 
+        if test -f vendor/manifest.json ; then
+          jq -S '.' "vendor/manifest.json" > "vendor/manifest.json.tmp"
+          mv "vendor/manifest.json.tmp" "vendor/manifest.json"
+        fi
+
         # Filter the files in DENO_DIR that we actually need
         OLD_DENO_DIR="$DENO_DIR"
         export DENO_DIR="$(mktemp -d)"
@@ -115,7 +137,7 @@ stdenvNoCC.mkDerivation (
           mkdir -p "$(dirname "$target_file")"
           # There should only be registry.json files here
           # echo '###############################################################################'
-          echo $file
+          # echo $file
           # cat $file
 
           jq -Sc '.' "$OLD_DENO_DIR/$file" > "$target_file"
@@ -134,9 +156,12 @@ stdenvNoCC.mkDerivation (
         if test -f vendor/manifest.json ; then
           for import in $(cat vendor/manifest.json | jq -r '.modules | keys[]') ; do
             warning="$(cat vendor/manifest.json | jq -r '.modules["'"$import"'"].headers["x-deno-warning"]' || true)"
+            if test -z "$warning" || test "$warning" = "null" ; then
+              continue
+            fi
             echo "error: Import of '$import' produced a warning. This usually means, that your import is not locked. While this does not always affect reproducibility, it significantly increases the chance of weird errors if we allowed this. You don't like weird bugs, do you? For this reason I am now aborting your build and forcing you to fix it." >&2
             echo "reference: $warning" >&2
-            echo "fix: Add the import to your '"'${denoJson}'"' file and lock it by running 'deno add \"$import\"'" >&2
+            echo "fix: Add the import to your deno config file and lock it by running 'deno add \"$import\"'" >&2
             ERROR_OCCURRED=true
           done
         fi
