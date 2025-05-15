From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] buildDenoPackage: init
Date: Thu, 15 May 2025 19:12:09 +0000
Message-ID: <407434.patch.8bd1c5a119f9@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/8bd1c5a119f944fbad37a4de70ad185e1a4fd9f2
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/build-deno-package/default.nix       | 166 +++++++++
 .../deno/build-deno-package/hooks/default.nix |  29 ++
 .../hooks/deno-build-hook.sh                  |  50 +++
 .../hooks/deno-config-hook.sh                 | 108 ++++++
 .../hooks/deno-install-hook.sh                |  32 ++
 .../deno/fetch-deno-deps/.gitignore           |   4 +
 .../deno/fetch-deno-deps/default.nix          | 178 ++++++++++
 .../deno/fetch-deno-deps/deno.json            |   8 +
 .../deno/fetch-deno-deps/deno.lock            |  37 ++
 .../deno/fetch-deno-deps/prune-registries.ts  | 318 ++++++++++++++++++
 .../deno/fetch-deno-deps/shell.nix            |   7 +
 pkgs/test/build-deno-package/.gitignore       |   3 +
 .../build-deno-package/binaries/.gitignore    |   3 +
 .../build-deno-package/binaries/default.nix   |  25 ++
 .../build-deno-package/binaries/deno.json     |  13 +
 .../build-deno-package/binaries/deno.lock     | 217 ++++++++++++
 pkgs/test/build-deno-package/binaries/main.ts |  15 +
 pkgs/test/build-deno-package/default.nix      |  16 +
 .../build-deno-package/external/default.nix   |  30 ++
 pkgs/test/build-deno-package/shell.nix        |   9 +
 .../build-deno-package/workspaces/.gitignore  |   3 +
 .../build-deno-package/workspaces/default.nix |  39 +++
 .../build-deno-package/workspaces/deno.json   |   7 +
 .../build-deno-package/workspaces/deno.lock   | 227 +++++++++++++
 .../workspaces/sub1/deno.json                 |  10 +
 .../workspaces/sub1/main.ts                   |  13 +
 .../workspaces/sub2/deno.json                 |  10 +
 .../workspaces/sub2/main.ts                   |  13 +
 pkgs/test/default.nix                         |   2 +
 pkgs/top-level/all-packages.nix               |   6 +
 30 files changed, 1598 insertions(+)
 create mode 100644 pkgs/build-support/deno/build-deno-package/default.nix
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/default.nix
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
 create mode 100644 pkgs/build-support/deno/build-deno-package/hooks/deno-install-hook.sh
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/.gitignore
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/default.nix
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/deno.json
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/deno.lock
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts
 create mode 100644 pkgs/build-support/deno/fetch-deno-deps/shell.nix
 create mode 100644 pkgs/test/build-deno-package/.gitignore
 create mode 100644 pkgs/test/build-deno-package/binaries/.gitignore
 create mode 100644 pkgs/test/build-deno-package/binaries/default.nix
 create mode 100644 pkgs/test/build-deno-package/binaries/deno.json
 create mode 100644 pkgs/test/build-deno-package/binaries/deno.lock
 create mode 100644 pkgs/test/build-deno-package/binaries/main.ts
 create mode 100644 pkgs/test/build-deno-package/default.nix
 create mode 100644 pkgs/test/build-deno-package/external/default.nix
 create mode 100644 pkgs/test/build-deno-package/shell.nix
 create mode 100644 pkgs/test/build-deno-package/workspaces/.gitignore
 create mode 100644 pkgs/test/build-deno-package/workspaces/default.nix
 create mode 100644 pkgs/test/build-deno-package/workspaces/deno.json
 create mode 100644 pkgs/test/build-deno-package/workspaces/deno.lock
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub1/deno.json
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub1/main.ts
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub2/deno.json
 create mode 100644 pkgs/test/build-deno-package/workspaces/sub2/main.ts

diff --git a/pkgs/build-support/deno/build-deno-package/default.nix b/pkgs/build-support/deno/build-deno-package/default.nix
new file mode 100644
index 000000000000..e64d7080dce4
--- /dev/null
+++ b/pkgs/build-support/deno/build-deno-package/default.nix
@@ -0,0 +1,166 @@
+# NOTE: much of this structure is inspired from https://github.com/NixOS/nixpkgs/tree/fff29a3e5f7991512e790617d1a693df5f3550f6/pkgs/build-support/node
+{
+  stdenvNoCC,
+  deno,
+  denort,
+  diffutils,
+  zip,
+  jq,
+  fetchDenoDeps,
+  buildPackages,
+  breakpointHook,
+  lib,
+}:
+{
+  name ? "${args.pname}-${args.version}",
+  src ? null,
+  # The output hash of the dependencies for this project.
+  denoDepsHash ? "",
+  # The host platform, the output binary is compiled for.
+  hostPlatform ? builtins.currentSystem,
+  # A list of strings, which are names of impure env vars passed to the deps build.
+  # Example:
+  # `[ "NPM_TOKEN" ]`
+  # They will be forwarded to `deno install`.
+  # It can be used to set tokens for private NPM registries (in an `.npmrc` file).
+  # In multi user installations of Nix, you need to set the env vars in the daemon (probably with systemd).
+  # In nixos: `systemd.services.nix-daemon.environment.NPM_TOKEN = "<token>";`
+  denoDepsImpureEnvVars ? [ ],
+  # An attr set with env vars as key value pairs.
+  # Example:
+  # `{ "NPM_TOKEN" = "<token>"; }`
+  # They will be forwarded to `deno install`.
+  # It can be used to set tokens for private NPM registries (in an `.npmrc` file).
+  # You could pass these tokens from the cli with `--arg` (this can make your builds painful).
+  denoDepsInjectedEnvVars ? { },
+  # TODO: source overrides like in buildNpmPackage, i.e. injecting nix packages into the denoDeps
+  # this is more involved, since they can't directly be injected into the fixed output derivation
+  # of fetchDenoDeps. Instead we need to patch the lock file and remove the packages we intend to
+  # inject, then we need to build the rest of the packages like before and in a
+  # second step create normal derivation with the injected packages.
+  # then the two need to be merged into a single denoDeps derivation and finally the lock file needs
+  # to be reverted back to it's original form.
+  # It is possible to manipulate the registry.json files of the injected packages so that deno accepts them as is.
+  denoDeps ? fetchDenoDeps {
+    inherit
+      src
+      denoDepsInjectedEnvVars
+      denoDepsImpureEnvVars
+      denoFlags
+      denoDir
+      ;
+    denoInstallFlags = builtins.filter (e: e != "--cached-only") denoInstallFlags;
+    name = "${name}-deno-deps";
+    hash = denoDepsHash;
+  },
+  # The package used for every deno command in the build
+  denoPackage ? deno,
+  # The package used as the runtime that is bundled with the the src to create the binary.
+  denortPackage ? denort,
+  # The script to run to build the project.
+  # You still need to specify in the installPhase, what artifacts to copy to `$out`.
+  denoTaskScript ? "build",
+  # If not null, create a binary using the specified path as the entrypoint,
+  # copy it to `$out/bin` in installPhase and fix it in fixupPhase.
+  binaryEntrypointPath ? null,
+  # Flags to pass to all deno commands.
+  denoFlags ? [ ],
+  # Flags to pass to `deno task ${denoTaskScript}`.
+  denoTaskFlags ? [ ],
+  # Flags to pass to `deno compile`.
+  denoCompileFlags ? [ ],
+  # Flags to pass to `deno install`.
+  denoInstallFlags ? [
+    "--allow-scripts"
+    "--frozen"
+    "--cached-only"
+  ],
+  nativeBuildInputs ? [ ],
+  dontFixup ? true,
+  # Custom denoConfigHook
+  denoConfigHook ? null,
+  # Custom denoBuildHook
+  denoBuildHook ? null,
+  # Custom denoInstallHook
+  denoInstallHook ? null,
+  # Path to deno workspace, where the denoTaskScript should be run
+  denoWorkspacePath ? null,
+  # Unquoted string injected before `deno task`
+  denoTaskPrefix ? "",
+  # Unquoted string injected after `deno task` and all its flags
+  denoTaskSuffix ? "",
+  # Used as the name of the local DENO_DIR
+  denoDir ? "./.deno",
+  ...
+}@args:
+let
+  denoFlags_ = builtins.concatStringsSep " " denoFlags;
+  denoTaskFlags_ = builtins.concatStringsSep " " denoTaskFlags;
+  denoCompileFlags_ = builtins.concatStringsSep " " denoCompileFlags;
+  denoInstallFlags_ = builtins.concatStringsSep " " denoInstallFlags;
+
+  args' = builtins.removeAttrs args [ "denoDepsInjectedEnvVars" ];
+
+  denoHooks =
+    (buildPackages.denoHooks.override {
+      denort = denortPackage;
+    })
+      {
+        inherit denoTaskSuffix denoTaskPrefix binaryEntrypointPath;
+      };
+  systemLookupTable = {
+    "x86_64-darwin" = "x86_64-apple-darwin";
+    "arm64-darwin" = "aarch64-apple-darwin";
+    "aarch64-darwin" = "aarch64-apple-darwin";
+    "x86_64-linux" = "x86_64-unknown-linux-gnu";
+    "arm64-linux" = "aarch64-unknown-linux-gnu";
+    "aarch64-linux" = "aarch64-unknown-linux-gnu";
+  };
+  hostPlatform_ =
+    if builtins.hasAttr hostPlatform systemLookupTable then
+      systemLookupTable."${hostPlatform}"
+    else
+      (lib.systems.elaborate hostPlatform).config;
+in
+stdenvNoCC.mkDerivation (
+  args'
+  // {
+    inherit
+      name
+      denoDeps
+      src
+      denoFlags_
+      denoTaskFlags_
+      denoCompileFlags_
+      denoInstallFlags_
+      binaryEntrypointPath
+      hostPlatform_
+      denoWorkspacePath
+      denoTaskScript
+      ;
+
+    nativeBuildInputs = nativeBuildInputs ++ [
+      # Prefer passed hooks
+      (if denoConfigHook != null then denoConfigHook else denoHooks.denoConfigHook)
+      (if denoBuildHook != null then denoBuildHook else denoHooks.denoBuildHook)
+      (if denoInstallHook != null then denoInstallHook else denoHooks.denoInstallHook)
+      denoPackage
+      diffutils
+      zip
+      jq
+      breakpointHook
+    ];
+
+    DENO_DIR = denoDir;
+
+    dontFixup = if binaryEntrypointPath != null then false else dontFixup;
+
+    passthru = {
+      inherit denoDeps;
+    };
+
+    meta = (args.meta or { }) // {
+      platforms = args.meta.platforms or denoPackage.meta.platforms;
+    };
+  }
+)
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/default.nix b/pkgs/build-support/deno/build-deno-package/hooks/default.nix
new file mode 100644
index 000000000000..e6044020e2f1
--- /dev/null
+++ b/pkgs/build-support/deno/build-deno-package/hooks/default.nix
@@ -0,0 +1,29 @@
+{
+  makeSetupHook,
+  denort,
+  lib,
+}:
+{
+  denoTaskSuffix,
+  denoTaskPrefix,
+  binaryEntrypointPath,
+}:
+{
+  denoConfigHook = makeSetupHook {
+    name = "deno-config-hook";
+    substitutions = {
+      denortBinary = lib.optionalString (binaryEntrypointPath != null) "${denort}/bin/denort";
+    };
+  } ./deno-config-hook.sh;
+
+  denoBuildHook = makeSetupHook {
+    name = "deno-build-hook";
+    substitutions = {
+      inherit denoTaskSuffix denoTaskPrefix;
+    };
+  } ./deno-build-hook.sh;
+
+  denoInstallHook = makeSetupHook {
+    name = "deno-install-hook";
+  } ./deno-install-hook.sh;
+}
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
new file mode 100644
index 000000000000..cdb3051eaa6d
--- /dev/null
+++ b/pkgs/build-support/deno/build-deno-package/hooks/deno-build-hook.sh
@@ -0,0 +1,50 @@
+# shellcheck shell=bash
+
+denoBuildHook() {
+  echo "Executing denoBuildHook"
+
+  runHook preBuild
+
+  if [ -n "${binaryEntrypointPath-}" ]; then
+    echo "Creating binary"
+
+    package_name=$(jq -r '.name' deno.json)
+    if [ "$package_name" == "null" ]; then
+      package_name="$name"
+    fi
+
+    deno compile \
+      --output "$package_name" \
+      --target "$hostPlatform_" \
+      "${denoWorkspacePath+$denoWorkspacePath/}$binaryEntrypointPath" \
+      $denoCompileFlags \
+      $denoFlags
+
+  elif [ -n "${denoTaskScript-}" ]; then
+    if ! @denoTaskPrefix@ deno task ${denoWorkspacePath+--cwd=$denoWorkspacePath} "$denoTaskScript" $denoTaskFlags $denoFlags @denoTaskSuffix@; then
+      echo
+      echo 'ERROR: `deno task` failed'
+      echo
+      echo "Here are a few things you can try, depending on the error:"
+      echo "1. Make sure your task script ($denoTaskScript) exists"
+      echo
+
+      exit 1
+    fi
+  else
+    echo
+    echo "ERROR: nothing to do in buildPhase"
+    echo "Specify either 'binaryEntrypointPath' or 'denoTaskScript' or override 'buildPhase'"
+    echo
+
+    exit 1
+  fi
+
+  runHook postBuild
+
+  echo "Finished denoBuildHook"
+}
+
+if [ -z "${buildPhase-}" ]; then
+  buildPhase=denoBuildHook
+fi
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
new file mode 100644
index 000000000000..28b6304c6ca4
--- /dev/null
+++ b/pkgs/build-support/deno/build-deno-package/hooks/deno-config-hook.sh
@@ -0,0 +1,108 @@
+# shellcheck shell=bash
+
+denoConfigHook() {
+  echo "Executing denoConfigHook"
+
+  if [ -z "${denoDeps-}" ]; then
+    echo
+    echo "ERROR: no dependencies were specified"
+    echo 'Hint: set `denoDeps` if using these hooks individually. If this is happening with `buildDenoPackage`, please open an issue.'
+    echo
+
+    exit 1
+  fi
+
+  local -r cacheLockfile="$denoDeps/deno.lock"
+  local -r srcLockfile="$PWD/deno.lock"
+
+  echo "Validating consistency between $srcLockfile and $cacheLockfile"
+
+  if ! diff "$srcLockfile" "$cacheLockfile"; then
+    # If the diff failed, first double-check that the file exists, so we can
+    # give a friendlier error msg.
+    if ! [ -e "$srcLockfile" ]; then
+      echo
+      echo "ERROR: Missing deno.lock from src. Expected to find it at: $srcLockfile"
+      echo
+
+      exit 1
+    fi
+
+    if ! [ -e "$cacheLockfile" ]; then
+      echo
+      echo "ERROR: Missing lockfile from cache. Expected to find it at: $cacheLockfile"
+      echo
+
+      exit 1
+    fi
+
+    echo
+    echo "ERROR: denoDepsHash is out of date"
+    echo
+    echo "The deno.lock in src is not the same as the in $denoDeps."
+    echo
+    echo "To fix the issue:"
+    echo '1. Use `lib.fakeHash` as the denoDepsHash value'
+    echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+    echo "3. Copy the 'got: sha256-' value back into the denoDepsHash field"
+    echo
+
+    exit 1
+  fi
+
+  # NOTE: we need to use vendor in the build too, since we used it for the deps
+  useVendor() {
+    jq '.vendor = true' deno.json >temp.json &&
+      rm -f deno.json &&
+      mv temp.json deno.json
+  }
+  echo "Adding vendor to deno.json"
+  useVendor
+
+  echo "Installing dependencies"
+
+  export DENO_DIR="$(pwd)"/"$DENO_DIR"
+
+  installDeps() {
+    if [[ -d "$denoDeps/.deno" ]]; then
+      cp -r --no-preserve=mode "$denoDeps/.deno" "$DENO_DIR"
+    fi
+    if [[ -d "$denoDeps/vendor" ]]; then
+      cp -r --no-preserve=mode "$denoDeps/vendor" ./vendor
+    fi
+    if [[ -d "$denoDeps/node_modules" ]]; then
+      cp -r --no-preserve=mode "$denoDeps/node_modules" ./node_modules
+    fi
+  }
+  installDeps
+
+  if ! deno install $denoInstallFlags_ $denoFlags_; then
+    echo
+    echo "ERROR: deno failed to install dependencies"
+    echo
+
+    exit 1
+  fi
+
+  installDenort() {
+    version="$(deno --version | head -1 | awk '{print $2}')"
+    zipfile=denort-"$hostPlatform_".zip
+    dir="$DENO_DIR"/dl/release/v"$version"
+    mkdir -p "$dir"
+    cp "@denortBinary@" ./denort
+    zip "$dir"/"$zipfile" ./denort
+    rm ./denort
+  }
+  if [ -n "${binaryEntrypointPath-}" ]; then
+    echo "Installing denort for binary build"
+    installDenort
+  fi
+
+  patchShebangs .deno
+  patchShebangs node_modules
+  patchShebangs vendor
+
+  echo "Finished denoConfigHook"
+}
+
+postPatchHooks+=(denoConfigHook)
diff --git a/pkgs/build-support/deno/build-deno-package/hooks/deno-install-hook.sh b/pkgs/build-support/deno/build-deno-package/hooks/deno-install-hook.sh
new file mode 100644
index 000000000000..969c59da5809
--- /dev/null
+++ b/pkgs/build-support/deno/build-deno-package/hooks/deno-install-hook.sh
@@ -0,0 +1,32 @@
+# shellcheck shell=bash
+
+denoInstallHook() {
+  echo "Executing denoInstallHook"
+
+  runHook preInstall
+
+  if [ -n "${binaryEntrypointPath-}" ]; then
+    package_name=$(jq -r '.name' deno.json)
+    if [ "$package_name" == "null" ]; then
+      package_name="$name"
+    fi
+
+    mkdir -p "$out/bin"
+    cp "$package_name"* "$out/bin"
+  else
+    echo
+    echo "ERROR: nothing to do in installPhase"
+    echo "Specify either 'binaryEntrypointPath' or override 'installPhase'"
+    echo
+
+    exit 1
+  fi
+
+  runHook postInstall
+
+  echo "Finished denoInstallHook"
+}
+
+if [ -z "${dontDenoInstall-}" ] && [ -z "${installPhase-}" ]; then
+  installPhase=denoInstallHook
+fi
diff --git a/pkgs/build-support/deno/fetch-deno-deps/.gitignore b/pkgs/build-support/deno/fetch-deno-deps/.gitignore
new file mode 100644
index 000000000000..95aecda46ec1
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/.gitignore
@@ -0,0 +1,4 @@
+.deno/
+vendor/
+node_modules/
+.direnv
diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
new file mode 100644
index 000000000000..9d4c43c0bb08
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -0,0 +1,178 @@
+# NOTE: much of this structure is inspired from https://github.com/NixOS/nixpkgs/tree/fff29a3e5f7991512e790617d1a693df5f3550f6/pkgs/build-support/node
+{
+  lib,
+  stdenvNoCC,
+  deno,
+  jq,
+  cacert,
+}:
+{
+  fetchDenoDeps =
+    {
+      name ? "deno-deps",
+      src,
+      hash,
+      denoPackage ? deno,
+      denoFlags ? [ ],
+      denoInstallFlags ? [
+        "--allow-scripts"
+        "--frozen"
+      ],
+      nativeBuildInputs ? [ ],
+      denoDepsImpureEnvVars ? [ ],
+      denoDepsInjectedEnvVars ? { },
+      denoDir ? "./.deno",
+      ...
+    }@args:
+    let
+      hash_ =
+        if hash != "" then
+          { outputHash = hash; }
+        else
+          {
+            outputHash = "";
+            outputHashAlgo = "sha256";
+          };
+      denoInstallFlags_ = builtins.concatStringsSep " " denoInstallFlags;
+      denoFlags_ = builtins.concatStringsSep " " denoFlags;
+      denoDepsInjectedEnvVarsString =
+        if denoDepsInjectedEnvVars != { } then
+          lib.attrsets.foldlAttrs (
+            acc: name: value:
+            "${acc} ${name}=${value}"
+          ) "" denoDepsInjectedEnvVars
+        else
+          "";
+      # need to remove denoDepsInjectedEnvVars, since it's an attrset and
+      # stdenv.mkDerivation would try to convert it to string
+      args' = builtins.removeAttrs args [ "denoDepsInjectedEnvVars" ];
+    in
+    stdenvNoCC.mkDerivation (
+      args'
+      // {
+        inherit name src;
+
+        nativeBuildInputs = nativeBuildInputs ++ [
+          denoPackage
+          jq
+        ];
+
+        DENO_DIR = denoDir;
+
+        buildPhase = ''
+          runHook preBuild
+
+          if [[ ! -e "deno.json" ]]; then
+            echo ""
+            echo "ERROR: deno.json required, but not found"
+            echo ""
+            exit 1
+          fi
+
+          if [[ ! -e "deno.lock" ]]; then
+            echo ""
+            echo "ERROR: deno.lock required, but not found"
+            echo ""
+            exit 1
+          fi
+
+          # NOTE: using vendor reduces the pruning effort a little
+          useVendor() {
+              jq '.vendor = true' deno.json >temp.json && \
+              rm -f deno.json && \
+              mv temp.json deno.json
+          }
+          useVendor
+
+          # uses $DENO_DIR
+          ${denoDepsInjectedEnvVarsString} deno install ${denoInstallFlags_} ${denoFlags_}
+
+          echo "pruning non reproducible files"
+
+          # `node_modules` is used when there are install scripts in a dependencies' package.json.
+          # these install scripts can also require internet, so they should also be executed in this fetcher
+          pruneNonReproducibles() {
+              export tempDenoDir="$DENO_DIR"
+
+              # `registry.json` files can't just be deleted, else deno install won't work,
+              # but they contain non reproducible data,
+              # which needs to be pruned, leaving only the necessary data behind.
+              # This pruning is done with a helper script written in typescript and executed with deno
+              DENO_DIR=./extra_deno_cache deno run \
+                --lock="${./deno.lock}" \
+                --config="${./deno.json}" \
+                --allow-all \
+                "${./prune-registries.ts}" \
+                --lock-json="./deno.lock" \
+                --cache-path="$tempDenoDir" \
+                --vendor-path="./vendor"
+
+              # Keys in `registry.json` files are not deterministically sorted,
+              # so we do it here.
+              for file in $(find -L "$DENO_DIR" -name registry.json -type f); do
+                  jq --sort-keys '.' "$file" >temp.json && \
+                  rm -f "$file" && \
+                  mv temp.json "$file"
+              done
+
+              # There are various small databases used by deno for caching that
+              # we can simply delete.
+              find -L ./node_modules -name '*cache_v2-shm' -type f | xargs rm -f
+              find -L ./node_modules -name '*cache_v2-wal' -type f | xargs rm -f
+              find -L ./node_modules -name 'dep_analysis_cache_v2' -type f | xargs rm -f
+              find -L ./node_modules -name 'node_analysis_cache_v2' -type f | xargs rm -f
+              find -L ./node_modules -name v8_code_cache_v2 -type f | xargs rm -f
+              rm -f ./node_modules/.deno/.deno.lock.poll
+              rm -f "$DENO_DIR"/dep_analysis_cache_v2-shm
+              rm -f "$DENO_DIR"/dep_analysis_cache_v2-wal
+              rm -f "$DENO_DIR"/dep_analysis_cache_v2
+          }
+          pruneNonReproducibles
+
+          runHook postBuild
+        '';
+
+        installPhase = ''
+          runHook preInstall
+
+          if [[ -d "$DENO_DIR" ]]; then
+            mkdir -p $out/$DENO_DIR
+            cp -r --no-preserve=mode $DENO_DIR $out
+          fi
+          if [[ -d "./vendor" ]]; then
+            mkdir -p $out/vendor
+            cp -r --no-preserve=mode ./vendor $out
+          fi
+          if [[ -d "./node_modules" ]]; then
+            mkdir -p $out/node_modules
+            cp -r --no-preserve=mode ./node_modules $out
+          fi
+
+          cp ./deno.lock $out
+
+          runHook postInstall
+        '';
+
+        dontFixup = true;
+
+        outputHashMode = "recursive";
+
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ denoDepsImpureEnvVars;
+
+        SSL_CERT_FILE =
+          if
+            (
+              hash_.outputHash == ""
+              || hash_.outputHash == lib.fakeSha256
+              || hash_.outputHash == lib.fakeSha512
+              || hash_.outputHash == lib.fakeHash
+            )
+          then
+            "${cacert}/etc/ssl/certs/ca-bundle.crt"
+          else
+            "/no-cert-file.crt";
+
+      }
+      // hash_
+    );
+}
diff --git a/pkgs/build-support/deno/fetch-deno-deps/deno.json b/pkgs/build-support/deno/fetch-deno-deps/deno.json
new file mode 100644
index 000000000000..12c616d6daca
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/deno.json
@@ -0,0 +1,8 @@
+{
+    "imports": {
+        "@std/cli": "jsr:@std/cli@1.0.16",
+        "@std/fs": "jsr:@std/fs@1.0.16",
+        "@std/path": "jsr:@std/path@1.0.9",
+        "ini": "npm:ini@5.0.0"
+    }
+}
diff --git a/pkgs/build-support/deno/fetch-deno-deps/deno.lock b/pkgs/build-support/deno/fetch-deno-deps/deno.lock
new file mode 100644
index 000000000000..0a3333e5020b
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/deno.lock
@@ -0,0 +1,37 @@
+{
+  "version": "4",
+  "specifiers": {
+    "jsr:@std/cli@1.0.16": "1.0.16",
+    "jsr:@std/fs@1.0.16": "1.0.16",
+    "jsr:@std/path@1.0.9": "1.0.9",
+    "jsr:@std/path@^1.0.8": "1.0.9",
+    "npm:ini@5.0.0": "5.0.0"
+  },
+  "jsr": {
+    "@std/cli@1.0.16": {
+      "integrity": "02df293099c35b9e97d8ca05f57f54bd1ee08134f25d19a4756b3924695f4b00"
+    },
+    "@std/fs@1.0.16": {
+      "integrity": "81878f62b6eeda0bf546197fc3daa5327c132fee1273f6113f940784a468b036",
+      "dependencies": [
+        "jsr:@std/path@^1.0.8"
+      ]
+    },
+    "@std/path@1.0.9": {
+      "integrity": "260a49f11edd3db93dd38350bf9cd1b4d1366afa98e81b86167b4e3dd750129e"
+    }
+  },
+  "npm": {
+    "ini@5.0.0": {
+      "integrity": "sha512-+N0ngpO3e7cRUWOJAS7qw0IZIVc6XPrW4MlFBdD066F2L4k1L6ker3hLqSq7iXxU5tgS4WGkIUElWn5vogAEnw=="
+    }
+  },
+  "workspace": {
+    "dependencies": [
+      "jsr:@std/cli@1.0.16",
+      "jsr:@std/fs@1.0.16",
+      "jsr:@std/path@1.0.9",
+      "npm:ini@5.0.0"
+    ]
+  }
+}
diff --git a/pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts b/pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts
new file mode 100644
index 000000000000..d0c95414d747
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/prune-registries.ts
@@ -0,0 +1,318 @@
+#!/usr/bin/env deno
+import { parseArgs } from "@std/cli/parse-args";
+import { walkSync } from "@std/fs/walk";
+
+/**
+ * NOTE: The problem this script solves, is that in every npm dependency in the deno cache
+ * is a registry.json file, which serves as a sort of local registry cache for the deno cli.
+ * Such a file looks like this (with deno v2.1.4):
+ * ```json
+ * {
+ *   "name": "@floating-ui/core",
+ *   "versions": {
+ *     "0.7.0": { ... },
+ *     "1.6.0": { ... },
+ *     "0.1.2": { ... },
+ *     ...
+ *   },
+ *   "dist-tags": { "latest": "1.7.0" }
+ * }
+ * ```
+ * The deno cli will look into this file when called to look up if the required versions are there.
+ * The problem is that the available versions for a package change over time. The registry.json files
+ * need to be part of the fixed output derivation, which will eventually change the hash of the FOD,
+ * if all those unwanted versions aren't pruned.
+ *
+ * On top of that a similar thing happens for jsr packages in the vendor directory
+ * with `meta.json` files. These also need to be pruned.
+ * Such a file looks like this (with deno v2.1.4):
+ * ```json
+ * {
+ *   "scope": "std",
+ *   "name": "internal",
+ *   "latest": "1.0.6",
+ *   "versions": {
+ *     "0.202.0": {},
+ *     "1.0.1": {},
+ *     "0.225.0": {
+ *       "yanked": true
+ *     },
+ * }
+ * ```
+ */
+
+type PackageSpecifiers = {
+  [packageIdent: `${string}:${string}`]: string;
+};
+
+type LockJson = {
+  specifiers: PackageSpecifiers;
+  version: string;
+  workspace: any;
+  [registry: string]: any;
+};
+
+type Config = {
+  lockJson: LockJson;
+  cachePath: string;
+  vendorPath: string;
+};
+
+type PackageInfo = {
+  full: string;
+  registry: string | undefined;
+  scope: string | undefined;
+  name: string;
+  version: string;
+  suffix: string | undefined;
+};
+
+type PackagesByRegistry = {
+  [registry: string]: {
+    [packageName: string]: {
+      [version: string]: PackageInfo;
+    };
+  };
+};
+
+type PathsByRegistry = {
+  [packageRegistry: string]: string[];
+};
+
+type RegistryJson = {
+  "dist-tags": any;
+  versions: { [version: string]: any };
+  name: string;
+};
+
+type MetaJson = {
+  scope: string;
+  name: string;
+  latest: string;
+  versions: {
+    [version: string]: any;
+  };
+};
+
+function getConfig(): Config {
+  const flags = parseArgs(Deno.args, {
+    string: ["lock-json", "cache-path", "vendor-path"],
+  });
+
+  if (!flags["lock-json"]) {
+    throw "--lock-json flag not set but required";
+  }
+  if (!flags["cache-path"]) {
+    throw "--cache-path flag not set but required";
+  }
+  if (!flags["vendor-path"]) {
+    throw "--vendor-path flag not set but required";
+  }
+
+  const lockJson = JSON.parse(
+    new TextDecoder("utf-8").decode(Deno.readFileSync(flags["lock-json"]))
+  );
+  if (!lockJson) {
+    throw `could not parse lockJson at ${flags["lock-json"]}`;
+  }
+
+  return {
+    lockJson,
+    cachePath: flags["cache-path"],
+    vendorPath: flags["vendor-path"],
+  };
+}
+
+function getAllPackageRegistries(specifiers: PackageSpecifiers): Set<string> {
+  return Object.keys(specifiers).reduce((acc: Set<string>, v: string) => {
+    const s = v.split(":");
+    if (s.length !== 2) {
+      throw "unexpected registry format";
+    }
+    const registry = s[0];
+    acc.add(registry);
+    return acc;
+  }, new Set());
+}
+
+function parsePackageSpecifier(packageSpecifier: string): PackageInfo {
+  const match =
+    /^((?<registry>.*):)?((?<scope>@.*?)\/)?(?<name>.*?)@(?<version>.*?)(?<suffix>_.*)?$/.exec(
+      packageSpecifier
+    );
+  if (
+    match !== null &&
+    match.groups?.name !== undefined &&
+    match.groups?.version !== undefined
+  ) {
+    return {
+      // npm:@amazn/style-dictionary@4.2.4_prettier@3.5.3
+      full: match[0],
+      // npm
+      registry: match.groups?.registry,
+      // @amazn
+      scope: match.groups?.scope,
+      // style-dictionary
+      name: match.groups?.name,
+      // 4.2.4
+      version: match.groups?.version,
+      // _prettier@3.5.3
+      suffix: match.groups?.suffix,
+    };
+  }
+
+  throw "unexpected package specifier format";
+}
+
+function getScopedName(name: string, scope?: string): string {
+  if (scope !== undefined) {
+    return `${scope[0] === "@" ? "" : "@"}${scope}/${name}`;
+  }
+  return name;
+}
+
+function getAllPackagesByPackageRegistry(
+  lockJson: LockJson,
+  registries: Set<string>
+): PackagesByRegistry {
+  const result: PackagesByRegistry = {};
+  for (const registry of Array.from(registries)) {
+    const packageInfosOfRegistries = Object.keys(lockJson[registry]).map(
+      parsePackageSpecifier
+    );
+    result[registry] = {};
+    for (const packageInfo of packageInfosOfRegistries) {
+      const scopedName = getScopedName(packageInfo.name, packageInfo.scope);
+      if (result[registry][scopedName] === undefined) {
+        result[registry][scopedName] = {};
+      }
+      result[registry][scopedName][packageInfo.version] = packageInfo;
+    }
+  }
+  return result;
+}
+
+function findRegistryJsonPaths(
+  cachePath: string,
+  nonJsrPackages: PackagesByRegistry
+): PathsByRegistry {
+  const result: PathsByRegistry = {};
+  for (const registry of Object.keys(nonJsrPackages)) {
+    const path = `${cachePath}/${registry}`;
+    const registryJsonPaths = Array.from(walkSync(path))
+      .filter((v) => v.name === "registry.json")
+      .map((v) => v.path);
+    result[registry] = registryJsonPaths;
+  }
+  return result;
+}
+
+function pruneRegistryJsonFiles(
+  nonJsrPackages: PackagesByRegistry,
+  registryJsonPathsByRegistry: PathsByRegistry
+): void {
+  for (const [registry, paths] of Object.entries(registryJsonPathsByRegistry)) {
+    for (const path of paths) {
+      const registryJson: RegistryJson = JSON.parse(
+        new TextDecoder("utf-8").decode(Deno.readFileSync(path))
+      );
+
+      const scopedName = registryJson.name;
+      const packageInfoByVersion = nonJsrPackages[registry][scopedName];
+      if (!packageInfoByVersion) {
+        throw `could not find key "${scopedName}" in\n${Object.keys(
+          nonJsrPackages[registry]
+        )}`;
+      }
+
+      const newRegistryJson: RegistryJson = {
+        ...registryJson,
+        "dist-tags": {},
+        versions: {},
+      };
+
+      for (const version of Object.keys(packageInfoByVersion)) {
+        newRegistryJson.versions[version] = registryJson.versions[version];
+      }
+
+      Deno.writeFileSync(
+        path,
+        new TextEncoder().encode(JSON.stringify(newRegistryJson))
+      );
+    }
+  }
+}
+
+function findMetaJsonPaths(
+  vendorPath: string,
+  jsrPackages: PackagesByRegistry
+): PathsByRegistry {
+  const result: PathsByRegistry = {};
+  for (const registry of Object.keys(jsrPackages)) {
+    const path = `${vendorPath}`;
+    const metaJsonPaths = Array.from(walkSync(path))
+      .filter((v) => v.name === "meta.json")
+      .map((v) => v.path);
+    result[registry] = metaJsonPaths;
+  }
+  return result;
+}
+
+function pruneMetaJsonFiles(
+  jsrPackages: PackagesByRegistry,
+  metaJsonPathsByRegistry: PathsByRegistry
+): void {
+  for (const [registry, paths] of Object.entries(metaJsonPathsByRegistry)) {
+    for (const path of paths) {
+      const metaJson: MetaJson = JSON.parse(
+        new TextDecoder("utf-8").decode(Deno.readFileSync(path))
+      );
+      const scopedName = getScopedName(metaJson.name, metaJson.scope);
+      const packageInfoByVersion = jsrPackages[registry][scopedName];
+      if (!packageInfoByVersion) {
+        throw `could not find key "${scopedName}" in\n${Object.keys(
+          jsrPackages[registry]
+        )}`;
+      }
+      const newMetaJson: MetaJson = {
+        ...metaJson,
+        latest: "",
+        versions: {},
+      };
+
+      for (const version of Object.keys(packageInfoByVersion)) {
+        newMetaJson.versions[version] = metaJson.versions[version];
+      }
+
+      Deno.writeFileSync(
+        path,
+        new TextEncoder().encode(JSON.stringify(newMetaJson))
+      );
+    }
+  }
+}
+
+function main() {
+  const config = getConfig();
+  const registries = getAllPackageRegistries(config.lockJson.specifiers);
+  const packages = getAllPackagesByPackageRegistry(config.lockJson, registries);
+
+  const jsrPackages = {
+    jsr: structuredClone(packages.jsr),
+  } satisfies PackagesByRegistry;
+  delete packages.jsr;
+  const nonJsrPackages = packages;
+
+  const metaJsonpaths = findMetaJsonPaths(config.vendorPath, jsrPackages);
+  pruneMetaJsonFiles(jsrPackages, metaJsonpaths);
+
+  const registryJsonPaths = findRegistryJsonPaths(
+    config.cachePath,
+    nonJsrPackages
+  );
+  pruneRegistryJsonFiles(nonJsrPackages, registryJsonPaths);
+}
+
+if (import.meta.main) {
+  main();
+}
diff --git a/pkgs/build-support/deno/fetch-deno-deps/shell.nix b/pkgs/build-support/deno/fetch-deno-deps/shell.nix
new file mode 100644
index 000000000000..c81e60e40d1e
--- /dev/null
+++ b/pkgs/build-support/deno/fetch-deno-deps/shell.nix
@@ -0,0 +1,7 @@
+let
+  pkgs = import ../../../../default.nix { };
+in
+pkgs.mkShell {
+  buildInputs = [ pkgs.deno ];
+  DENO_DIR = "./.deno";
+}
diff --git a/pkgs/test/build-deno-package/.gitignore b/pkgs/test/build-deno-package/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/binaries/.gitignore b/pkgs/test/build-deno-package/binaries/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/binaries/default.nix b/pkgs/test/build-deno-package/binaries/default.nix
new file mode 100644
index 000000000000..dd61288bd5be
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/default.nix
@@ -0,0 +1,25 @@
+{ pkgs, buildDenoPackage }:
+{
+  linux = buildDenoPackage rec {
+    pname = "test-deno-build-binaries-${targetSystem}";
+    version = "0.1.0";
+    denoDepsHash = "sha256-i+FKvKe1A38XBTk0YSuKshBpPXdAx+adWlXSCcmCJo8=";
+    src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
+    binaryEntrypointPath = "./main.ts";
+    targetSystem = "x86_64-linux";
+  };
+  # mac =
+  # let
+  #   targetSystem = "aarch64-darwin";
+  #  macpkgs = import ../../../../default.nix  { crossSystem = { config = "arm64-apple-darwin"; };};
+  # in
+  # buildDenoPackage {
+  #   pname = "test-deno-build-binaries-${targetSystem}";
+  #   version = "0.1.0";
+  #   denoDepsHash = "";
+  #   src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
+  #   binaryEntrypointPath = "./main.ts";
+  #   denortPackage = macpkgs.denort;
+  #   inherit targetSystem;
+  # };
+}
diff --git a/pkgs/test/build-deno-package/binaries/deno.json b/pkgs/test/build-deno-package/binaries/deno.json
new file mode 100644
index 000000000000..5e8a1c53d6a2
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/deno.json
@@ -0,0 +1,13 @@
+{
+  "name": "binary build",
+  "tasks": {
+      "build": "deno run --allow-all main.ts"
+  },
+  "imports": {
+      "@luca/cases": "jsr:@luca/cases@1.0.0",
+      "@std/cli": "jsr:@std/cli@1.0.17",
+      "cowsay": "npm:cowsay@1.6.0",
+      "cases": "https://deno.land/x/case@2.2.0/mod.ts"
+  },
+  "vendor": true
+}
diff --git a/pkgs/test/build-deno-package/binaries/deno.lock b/pkgs/test/build-deno-package/binaries/deno.lock
new file mode 100644
index 000000000000..8b78a2e14575
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/deno.lock
@@ -0,0 +1,217 @@
+{
+  "version": "4",
+  "specifiers": {
+    "jsr:@luca/cases@1.0.0": "1.0.0",
+    "jsr:@std/cli@1.0.17": "1.0.17",
+    "npm:cowsay@1.6.0": "1.6.0"
+  },
+  "jsr": {
+    "@luca/cases@1.0.0": {
+      "integrity": "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30"
+    },
+    "@std/cli@1.0.17": {
+      "integrity": "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b"
+    }
+  },
+  "npm": {
+    "ansi-regex@3.0.1": {
+      "integrity": "sha512-+O9Jct8wf++lXxxFc4hc8LsjaSq0HFzzL7cVsw8pRDIPdjKD2mT4ytDZlLuSBZ4cLKZFXIrMGO7DbQCtMJJMKw=="
+    },
+    "ansi-regex@5.0.1": {
+      "integrity": "sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ=="
+    },
+    "ansi-styles@4.3.0": {
+      "integrity": "sha512-zbB9rCJAT1rbjiVDb2hqKFHNYLxgtk8NURxZ3IZwD3F6NtxbXZQCnnSi1Lkx+IDohdPlFp222wVALIheZJQSEg==",
+      "dependencies": [
+        "color-convert"
+      ]
+    },
+    "camelcase@5.3.1": {
+      "integrity": "sha512-L28STB170nwWS63UjtlEOE3dldQApaJXZkOI1uMFfzf3rRuPegHaHesyee+YxQ+W6SvRDQV6UrdOdRiR153wJg=="
+    },
+    "cliui@6.0.0": {
+      "integrity": "sha512-t6wbgtoCXvAzst7QgXxJYqPt0usEfbgQdftEPbLL/cvv6HPE5VgvqCuAIDR0NgU52ds6rFwqrgakNLrHEjCbrQ==",
+      "dependencies": [
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1",
+        "wrap-ansi"
+      ]
+    },
+    "color-convert@2.0.1": {
+      "integrity": "sha512-RRECPsj7iu/xb5oKYcsFHSppFNnsj/52OVTRKb4zP5onXwVF3zVmmToNcOfGC+CRDpfK/U584fMg38ZHCaElKQ==",
+      "dependencies": [
+        "color-name"
+      ]
+    },
+    "color-name@1.1.4": {
+      "integrity": "sha512-dOy+3AuW3a2wNbZHIuMZpTcgjGuLU/uBL/ubcZF9OXbDo8ff4O8yVp5Bf0efS8uEoYo5q4Fx7dY9OgQGXgAsQA=="
+    },
+    "cowsay@1.6.0": {
+      "integrity": "sha512-8C4H1jdrgNusTQr3Yu4SCm+ZKsAlDFbpa0KS0Z3im8ueag+9pGOf3CrioruvmeaW/A5oqg9L0ar6qeftAh03jw==",
+      "dependencies": [
+        "get-stdin",
+        "string-width@2.1.1",
+        "strip-final-newline",
+        "yargs"
+      ]
+    },
+    "decamelize@1.2.0": {
+      "integrity": "sha512-z2S+W9X73hAUUki+N+9Za2lBlun89zigOyGrsax+KUQ6wKW4ZoWpEYBkGhQjwAjjDCkWxhY0VKEhk8wzY7F5cA=="
+    },
+    "emoji-regex@8.0.0": {
+      "integrity": "sha512-MSjYzcWNOA0ewAHpz0MxpYFvwg6yjy1NG3xteoqz644VCo/RPgnr1/GGt+ic3iJTzQ8Eu3TdM14SawnVUmGE6A=="
+    },
+    "find-up@4.1.0": {
+      "integrity": "sha512-PpOwAdQ/YlXQ2vj8a3h8IipDuYRi3wceVQQGYWxNINccq40Anw7BlsEXCMbt1Zt+OLA6Fq9suIpIWD0OsnISlw==",
+      "dependencies": [
+        "locate-path",
+        "path-exists"
+      ]
+    },
+    "get-caller-file@2.0.5": {
+      "integrity": "sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg=="
+    },
+    "get-stdin@8.0.0": {
+      "integrity": "sha512-sY22aA6xchAzprjyqmSEQv4UbAAzRN0L2dQB0NlN5acTTK9Don6nhoc3eAbUnpZiCANAMfd/+40kVdKfFygohg=="
+    },
+    "is-fullwidth-code-point@2.0.0": {
+      "integrity": "sha512-VHskAKYM8RfSFXwee5t5cbN5PZeq1Wrh6qd5bkyiXIf6UQcN6w/A0eXM9r6t8d+GYOh+o6ZhiEnb88LN/Y8m2w=="
+    },
+    "is-fullwidth-code-point@3.0.0": {
+      "integrity": "sha512-zymm5+u+sCsSWyD9qNaejV3DFvhCKclKdizYaJUuHA83RLjb7nSuGnddCHGv0hk+KY7BMAlsWeK4Ueg6EV6XQg=="
+    },
+    "locate-path@5.0.0": {
+      "integrity": "sha512-t7hw9pI+WvuwNJXwk5zVHpyhIqzg2qTlklJOf0mVxGSbe3Fp2VieZcduNYjaLDoy6p9uGpQEGWG87WpMKlNq8g==",
+      "dependencies": [
+        "p-locate"
+      ]
+    },
+    "p-limit@2.3.0": {
+      "integrity": "sha512-//88mFWSJx8lxCzwdAABTJL2MyWB12+eIY7MDL2SqLmAkeKU9qxRvWuSyTjm3FUmpBEMuFfckAIqEaVGUDxb6w==",
+      "dependencies": [
+        "p-try"
+      ]
+    },
+    "p-locate@4.1.0": {
+      "integrity": "sha512-R79ZZ/0wAxKGu3oYMlz8jy/kbhsNrS7SKZ7PxEHBgJ5+F2mtFW2fK2cOtBh1cHYkQsbzFV7I+EoRKe6Yt0oK7A==",
+      "dependencies": [
+        "p-limit"
+      ]
+    },
+    "p-try@2.2.0": {
+      "integrity": "sha512-R4nPAVTAU0B9D35/Gk3uJf/7XYbQcyohSKdvAxIRSNghFl4e71hVoGnBNQz9cWaXxO2I10KTC+3jMdvvoKw6dQ=="
+    },
+    "path-exists@4.0.0": {
+      "integrity": "sha512-ak9Qy5Q7jYb2Wwcey5Fpvg2KoAc/ZIhLSLOSBmRmygPsGwkVVt0fZa0qrtMz+m6tJTAHfZQ8FnmB4MG4LWy7/w=="
+    },
+    "require-directory@2.1.1": {
+      "integrity": "sha512-fGxEI7+wsG9xrvdjsrlmL22OMTTiHRwAMroiEeMgq8gzoLC/PQr7RsRDSTLUg/bZAZtF+TVIkHc6/4RIKrui+Q=="
+    },
+    "require-main-filename@2.0.0": {
+      "integrity": "sha512-NKN5kMDylKuldxYLSUfrbo5Tuzh4hd+2E8NPPX02mZtn1VuREQToYe/ZdlJy+J3uCpfaiGF05e7B8W0iXbQHmg=="
+    },
+    "set-blocking@2.0.0": {
+      "integrity": "sha512-KiKBS8AnWGEyLzofFfmvKwpdPzqiy16LvQfK3yv/fVH7Bj13/wl3JSR1J+rfgRE9q7xUJK4qvgS8raSOeLUehw=="
+    },
+    "string-width@2.1.1": {
+      "integrity": "sha512-nOqH59deCq9SRHlxq1Aw85Jnt4w6KvLKqWVik6oA9ZklXLNIOlqg4F2yrT1MVaTjAqvVwdfeZ7w7aCvJD7ugkw==",
+      "dependencies": [
+        "is-fullwidth-code-point@2.0.0",
+        "strip-ansi@4.0.0"
+      ]
+    },
+    "string-width@4.2.3": {
+      "integrity": "sha512-wKyQRQpjJ0sIp62ErSZdGsjMJWsap5oRNihHhu6G7JVO/9jIB6UyevL+tXuOqrng8j/cxKTWyWUwvSTriiZz/g==",
+      "dependencies": [
+        "emoji-regex",
+        "is-fullwidth-code-point@3.0.0",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "strip-ansi@4.0.0": {
+      "integrity": "sha512-4XaJ2zQdCzROZDivEVIDPkcQn8LMFSa8kj8Gxb/Lnwzv9A8VctNZ+lfivC/sV3ivW8ElJTERXZoPBRrZKkNKow==",
+      "dependencies": [
+        "ansi-regex@3.0.1"
+      ]
+    },
+    "strip-ansi@6.0.1": {
+      "integrity": "sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==",
+      "dependencies": [
+        "ansi-regex@5.0.1"
+      ]
+    },
+    "strip-final-newline@2.0.0": {
+      "integrity": "sha512-BrpvfNAE3dcvq7ll3xVumzjKjZQ5tI1sEUIKr3Uoks0XUl45St3FlatVqef9prk4jRDzhW6WZg+3bk93y6pLjA=="
+    },
+    "which-module@2.0.1": {
+      "integrity": "sha512-iBdZ57RDvnOR9AGBhML2vFZf7h8vmBjhoaZqODJBFWHVtKkDmKuHai3cx5PgVMrX5YDNp27AofYbAwctSS+vhQ=="
+    },
+    "wrap-ansi@6.2.0": {
+      "integrity": "sha512-r6lPcBGxZXlIcymEu7InxDMhdW0KDxpLgoFLcguasxCaJ/SOIZwINatK9KY/tf+ZrlywOKU0UDj3ATXUBfxJXA==",
+      "dependencies": [
+        "ansi-styles",
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "y18n@4.0.3": {
+      "integrity": "sha512-JKhqTOwSrqNA1NY5lSztJ1GrBiUodLMmIZuLiDaMRJ+itFd+ABVE8XBjOvIWL+rSqNDC74LCSFmlb/U4UZ4hJQ=="
+    },
+    "yargs-parser@18.1.3": {
+      "integrity": "sha512-o50j0JeToy/4K6OZcaQmW6lyXXKhq7csREXcDwk2omFPJEwUNOVtJKvmDr9EI1fAJZUyZcRF7kxGBWmRXudrCQ==",
+      "dependencies": [
+        "camelcase",
+        "decamelize"
+      ]
+    },
+    "yargs@15.4.1": {
+      "integrity": "sha512-aePbxDmcYW++PaqBsJ+HYUFwCdv4LVvdnhBy78E57PIor8/OVvhMrADFFEDh8DHDFRv/O9i3lPhsENjO7QX0+A==",
+      "dependencies": [
+        "cliui",
+        "decamelize",
+        "find-up",
+        "get-caller-file",
+        "require-directory",
+        "require-main-filename",
+        "set-blocking",
+        "string-width@4.2.3",
+        "which-module",
+        "y18n",
+        "yargs-parser"
+      ]
+    }
+  },
+  "redirects": {
+    "https://deno.land/x/case/mod.ts": "https://deno.land/x/case@2.2.0/mod.ts"
+  },
+  "remote": {
+    "https://deno.land/x/case@2.2.0/camelCase.ts": "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
+    "https://deno.land/x/case@2.2.0/constantCase.ts": "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
+    "https://deno.land/x/case@2.2.0/dotCase.ts": "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
+    "https://deno.land/x/case@2.2.0/headerCase.ts": "3f6c8ab2ab30a88147326bce28a00d1189ec98ab61c83ab72ce79e852afddc4a",
+    "https://deno.land/x/case@2.2.0/lowerCase.ts": "d75eb55cadfa589f9f2a973924a8a209054477d9574da669410f4d817ab25b41",
+    "https://deno.land/x/case@2.2.0/lowerFirstCase.ts": "b001efbf2d715b53d066b22cdbf8eda7f99aa7108e3d12fb02f80d499bae93d9",
+    "https://deno.land/x/case@2.2.0/mod.ts": "28b0b1329c7b18730799ac05627a433d9547c04b9bfb429116247c60edecd97b",
+    "https://deno.land/x/case@2.2.0/normalCase.ts": "085c8b6f9d69283c8b86f2e504d43278c2be8b7e56a3ed8d4a5f395e398bdc29",
+    "https://deno.land/x/case@2.2.0/paramCase.ts": "a234c9c17dfbaddee647b6571c2c90e8f6530123fed26c4546f4063d67c1609f",
+    "https://deno.land/x/case@2.2.0/pascalCase.ts": "4b3ef0a68173871a821d306d4067e8f72d42aeeef1eea6aeab30af6bfa3d7427",
+    "https://deno.land/x/case@2.2.0/pathCase.ts": "330a34b4df365b0291d8e36158235340131730aae6f6add66962ed2d0fbead4a",
+    "https://deno.land/x/case@2.2.0/sentenceCase.ts": "b312cef147a13b58ffdf3c36bf55b33aa8322c91f4aa9b32318f3911bb92327f",
+    "https://deno.land/x/case@2.2.0/snakeCase.ts": "e5ac1e08532ca397aa3150a0a3255d59f63a186d934e5094a8ffd24cbca7f955",
+    "https://deno.land/x/case@2.2.0/swapCase.ts": "bb03742fcf613f733890680ceca1b39b65ed290f36a317fcd47edd517c4e0e1e",
+    "https://deno.land/x/case@2.2.0/titleCase.ts": "c287131ea2c955e67cdd5cf604de96d31a8e2813305759922b9ed27e3be354e7",
+    "https://deno.land/x/case@2.2.0/types.ts": "8e2bd6edaa27c0d1972c0d5b76698564740f37b4d3787d58d1fb5f48de611e61",
+    "https://deno.land/x/case@2.2.0/upperCase.ts": "6cca267bb04d098bf4abf21e42e60c3e68ede89b12e525643c6b6eff3e10de34",
+    "https://deno.land/x/case@2.2.0/upperFirstCase.ts": "b964c2d8d3a85c78cd35f609135cbde99d84b9522a21470336b5af80a37facbd",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseRegexp.ts": "7d9ff02aad4ab6429eeab7c7353f7bcdd6cc5909a8bd3dda97918c8bbb7621ae",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseUpperRegexp.ts": "292de54a698370f90adcdf95727993d09888b7f33d17f72f8e54ba75f7791787",
+    "https://deno.land/x/case@2.2.0/vendor/nonWordRegexp.ts": "c1a052629a694144b48c66b0175a22a83f4d61cb40f4e45293fc5d6b123f927e"
+  },
+  "workspace": {
+    "dependencies": [
+      "jsr:@luca/cases@1.0.0",
+      "jsr:@std/cli@1.0.17",
+      "npm:cowsay@1.6.0"
+    ]
+  }
+}
diff --git a/pkgs/test/build-deno-package/binaries/main.ts b/pkgs/test/build-deno-package/binaries/main.ts
new file mode 100644
index 000000000000..0d8b922bac22
--- /dev/null
+++ b/pkgs/test/build-deno-package/binaries/main.ts
@@ -0,0 +1,15 @@
+import { camelCase } from "@luca/cases";
+import { say } from "cowsay";
+import { pascalCase } from "cases";
+import { parseArgs } from "@std/cli";
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+console.log(camelCase(say({ text: flags.text })));
+console.log(pascalCase(say({ text: flags.text })));
diff --git a/pkgs/test/build-deno-package/default.nix b/pkgs/test/build-deno-package/default.nix
new file mode 100644
index 000000000000..3529a2ca15ee
--- /dev/null
+++ b/pkgs/test/build-deno-package/default.nix
@@ -0,0 +1,16 @@
+{ pkgs }:
+{
+  inherit (pkgs.callPackage ./workspaces { })
+    sub1
+    sub2
+    sub1Binary
+    ;
+  inherit (pkgs.callPackage ./binaries { })
+    linux
+    # mac
+    ;
+  inherit (pkgs.callPackage ./external { })
+    readma-cli-linux
+    fresh-init-cli-linux
+    ;
+}
diff --git a/pkgs/test/build-deno-package/external/default.nix b/pkgs/test/build-deno-package/external/default.nix
new file mode 100644
index 000000000000..3a8e123d3f61
--- /dev/null
+++ b/pkgs/test/build-deno-package/external/default.nix
@@ -0,0 +1,30 @@
+{ fetchFromGitHub, buildDenoPackage }:
+{
+  readma-cli-linux = buildDenoPackage rec {
+    pname = "readma-cli";
+    version = "2.11.0";
+    denoDepsHash = "sha256-uh+yaT8oPMD0FRENH4LaoCsvbWmQ0j+xPbAL3e4Mfws=";
+    src = fetchFromGitHub {
+      owner = "elcoosp";
+      repo = "readma";
+      rev = "${version}";
+      hash = "sha256-FVQTn+r7Ztj02vNvqFZIRIsokWeo1tPfFYffK2tvxjA=";
+    };
+    binaryEntrypointPath = "./cli/mod.ts";
+    targetSystem = "x86_64-linux";
+  };
+  fresh-init-cli-linux = buildDenoPackage {
+    pname = "fresh-init-cli";
+    version = "";
+    denoDepsHash = "sha256-ycSMUyY7xj+o9gIVwUWbcoN+5Gf27P2x0dFUmtWGGlQ=";
+    src = fetchFromGitHub {
+      owner = "denoland";
+      repo = "fresh";
+      rev = "c7c341b695bad8d0f3e3575e5fa9c82e0fa28bd4";
+      hash = "sha256-bC4akr4Wt4sRqGkgjNuXztW8Q6YBLBsbuIOhsXH8NQU=";
+    };
+    denoWorkspacePath = "./init";
+    binaryEntrypointPath = "./src/mod.ts";
+    targetSystem = "x86_64-linux";
+  };
+}
diff --git a/pkgs/test/build-deno-package/shell.nix b/pkgs/test/build-deno-package/shell.nix
new file mode 100644
index 000000000000..c04bf6d5da2d
--- /dev/null
+++ b/pkgs/test/build-deno-package/shell.nix
@@ -0,0 +1,9 @@
+let
+  pkgs = import <nixpkgs> { };
+in
+pkgs.mkShell {
+  buildInputs = [ pkgs.deno ];
+  DENO_DIR = "./.deno";
+
+  shellHook = '''';
+}
diff --git a/pkgs/test/build-deno-package/workspaces/.gitignore b/pkgs/test/build-deno-package/workspaces/.gitignore
new file mode 100644
index 000000000000..cb92b2a7589f
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/.gitignore
@@ -0,0 +1,3 @@
+.deno/
+node_modules/
+vendor/
diff --git a/pkgs/test/build-deno-package/workspaces/default.nix b/pkgs/test/build-deno-package/workspaces/default.nix
new file mode 100644
index 000000000000..8c621cf09b31
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/default.nix
@@ -0,0 +1,39 @@
+{ pkgs, buildDenoPackage }:
+rec {
+  sub1 = buildDenoPackage {
+    pname = "test-deno-build-workspaces-sub1";
+    version = "0.1.0";
+    denoDepsHash = "sha256-Qvn3g+2NeWpNCfmfqXtPcJU4+LwrOSh1nq51xAbZZhk=";
+    src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;
+    denoWorkspacePath = "./sub1";
+    denoTaskFlags = [
+      "--text"
+      "sub1"
+    ];
+    denoTaskSuffix = ">out.txt";
+    installPhase = ''
+      cp out.txt $out
+    '';
+  };
+  sub2 = buildDenoPackage {
+    pname = "test-deno-build-workspaces-sub2";
+    version = "0.1.0";
+    inherit (sub1) denoDeps src;
+    denoWorkspacePath = "./sub2";
+    denoTaskFlags = [
+      "--text"
+      "sub2"
+    ];
+    denoTaskSuffix = ">out.txt";
+    installPhase = ''
+      cp out.txt $out
+    '';
+  };
+  sub1Binary = buildDenoPackage {
+    pname = "test-deno-build-workspaces-sub1-binary";
+    version = "0.1.0";
+    inherit (sub1) denoDeps src;
+    denoWorkspacePath = "./sub1";
+    binaryEntrypointPath = "./main.ts";
+  };
+}
diff --git a/pkgs/test/build-deno-package/workspaces/deno.json b/pkgs/test/build-deno-package/workspaces/deno.json
new file mode 100644
index 000000000000..86437ea04197
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/deno.json
@@ -0,0 +1,7 @@
+{
+  "workspace":[
+    "./sub1",
+    "./sub2"
+  ],
+  "vendor": true
+}
diff --git a/pkgs/test/build-deno-package/workspaces/deno.lock b/pkgs/test/build-deno-package/workspaces/deno.lock
new file mode 100644
index 000000000000..5bebad8a64ef
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/deno.lock
@@ -0,0 +1,227 @@
+{
+  "version": "4",
+  "specifiers": {
+    "jsr:@luca/cases@1.0.0": "1.0.0",
+    "jsr:@std/cli@1.0.17": "1.0.17",
+    "npm:cowsay@1.6.0": "1.6.0"
+  },
+  "jsr": {
+    "@luca/cases@1.0.0": {
+      "integrity": "b5f9471f1830595e63a2b7d62821ac822a19e16899e6584799be63f17a1fbc30"
+    },
+    "@std/cli@1.0.17": {
+      "integrity": "e15b9abe629e17be90cc6216327f03a29eae613365f1353837fa749aad29ce7b"
+    }
+  },
+  "npm": {
+    "ansi-regex@3.0.1": {
+      "integrity": "sha512-+O9Jct8wf++lXxxFc4hc8LsjaSq0HFzzL7cVsw8pRDIPdjKD2mT4ytDZlLuSBZ4cLKZFXIrMGO7DbQCtMJJMKw=="
+    },
+    "ansi-regex@5.0.1": {
+      "integrity": "sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ=="
+    },
+    "ansi-styles@4.3.0": {
+      "integrity": "sha512-zbB9rCJAT1rbjiVDb2hqKFHNYLxgtk8NURxZ3IZwD3F6NtxbXZQCnnSi1Lkx+IDohdPlFp222wVALIheZJQSEg==",
+      "dependencies": [
+        "color-convert"
+      ]
+    },
+    "camelcase@5.3.1": {
+      "integrity": "sha512-L28STB170nwWS63UjtlEOE3dldQApaJXZkOI1uMFfzf3rRuPegHaHesyee+YxQ+W6SvRDQV6UrdOdRiR153wJg=="
+    },
+    "cliui@6.0.0": {
+      "integrity": "sha512-t6wbgtoCXvAzst7QgXxJYqPt0usEfbgQdftEPbLL/cvv6HPE5VgvqCuAIDR0NgU52ds6rFwqrgakNLrHEjCbrQ==",
+      "dependencies": [
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1",
+        "wrap-ansi"
+      ]
+    },
+    "color-convert@2.0.1": {
+      "integrity": "sha512-RRECPsj7iu/xb5oKYcsFHSppFNnsj/52OVTRKb4zP5onXwVF3zVmmToNcOfGC+CRDpfK/U584fMg38ZHCaElKQ==",
+      "dependencies": [
+        "color-name"
+      ]
+    },
+    "color-name@1.1.4": {
+      "integrity": "sha512-dOy+3AuW3a2wNbZHIuMZpTcgjGuLU/uBL/ubcZF9OXbDo8ff4O8yVp5Bf0efS8uEoYo5q4Fx7dY9OgQGXgAsQA=="
+    },
+    "cowsay@1.6.0": {
+      "integrity": "sha512-8C4H1jdrgNusTQr3Yu4SCm+ZKsAlDFbpa0KS0Z3im8ueag+9pGOf3CrioruvmeaW/A5oqg9L0ar6qeftAh03jw==",
+      "dependencies": [
+        "get-stdin",
+        "string-width@2.1.1",
+        "strip-final-newline",
+        "yargs"
+      ]
+    },
+    "decamelize@1.2.0": {
+      "integrity": "sha512-z2S+W9X73hAUUki+N+9Za2lBlun89zigOyGrsax+KUQ6wKW4ZoWpEYBkGhQjwAjjDCkWxhY0VKEhk8wzY7F5cA=="
+    },
+    "emoji-regex@8.0.0": {
+      "integrity": "sha512-MSjYzcWNOA0ewAHpz0MxpYFvwg6yjy1NG3xteoqz644VCo/RPgnr1/GGt+ic3iJTzQ8Eu3TdM14SawnVUmGE6A=="
+    },
+    "find-up@4.1.0": {
+      "integrity": "sha512-PpOwAdQ/YlXQ2vj8a3h8IipDuYRi3wceVQQGYWxNINccq40Anw7BlsEXCMbt1Zt+OLA6Fq9suIpIWD0OsnISlw==",
+      "dependencies": [
+        "locate-path",
+        "path-exists"
+      ]
+    },
+    "get-caller-file@2.0.5": {
+      "integrity": "sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg=="
+    },
+    "get-stdin@8.0.0": {
+      "integrity": "sha512-sY22aA6xchAzprjyqmSEQv4UbAAzRN0L2dQB0NlN5acTTK9Don6nhoc3eAbUnpZiCANAMfd/+40kVdKfFygohg=="
+    },
+    "is-fullwidth-code-point@2.0.0": {
+      "integrity": "sha512-VHskAKYM8RfSFXwee5t5cbN5PZeq1Wrh6qd5bkyiXIf6UQcN6w/A0eXM9r6t8d+GYOh+o6ZhiEnb88LN/Y8m2w=="
+    },
+    "is-fullwidth-code-point@3.0.0": {
+      "integrity": "sha512-zymm5+u+sCsSWyD9qNaejV3DFvhCKclKdizYaJUuHA83RLjb7nSuGnddCHGv0hk+KY7BMAlsWeK4Ueg6EV6XQg=="
+    },
+    "locate-path@5.0.0": {
+      "integrity": "sha512-t7hw9pI+WvuwNJXwk5zVHpyhIqzg2qTlklJOf0mVxGSbe3Fp2VieZcduNYjaLDoy6p9uGpQEGWG87WpMKlNq8g==",
+      "dependencies": [
+        "p-locate"
+      ]
+    },
+    "p-limit@2.3.0": {
+      "integrity": "sha512-//88mFWSJx8lxCzwdAABTJL2MyWB12+eIY7MDL2SqLmAkeKU9qxRvWuSyTjm3FUmpBEMuFfckAIqEaVGUDxb6w==",
+      "dependencies": [
+        "p-try"
+      ]
+    },
+    "p-locate@4.1.0": {
+      "integrity": "sha512-R79ZZ/0wAxKGu3oYMlz8jy/kbhsNrS7SKZ7PxEHBgJ5+F2mtFW2fK2cOtBh1cHYkQsbzFV7I+EoRKe6Yt0oK7A==",
+      "dependencies": [
+        "p-limit"
+      ]
+    },
+    "p-try@2.2.0": {
+      "integrity": "sha512-R4nPAVTAU0B9D35/Gk3uJf/7XYbQcyohSKdvAxIRSNghFl4e71hVoGnBNQz9cWaXxO2I10KTC+3jMdvvoKw6dQ=="
+    },
+    "path-exists@4.0.0": {
+      "integrity": "sha512-ak9Qy5Q7jYb2Wwcey5Fpvg2KoAc/ZIhLSLOSBmRmygPsGwkVVt0fZa0qrtMz+m6tJTAHfZQ8FnmB4MG4LWy7/w=="
+    },
+    "require-directory@2.1.1": {
+      "integrity": "sha512-fGxEI7+wsG9xrvdjsrlmL22OMTTiHRwAMroiEeMgq8gzoLC/PQr7RsRDSTLUg/bZAZtF+TVIkHc6/4RIKrui+Q=="
+    },
+    "require-main-filename@2.0.0": {
+      "integrity": "sha512-NKN5kMDylKuldxYLSUfrbo5Tuzh4hd+2E8NPPX02mZtn1VuREQToYe/ZdlJy+J3uCpfaiGF05e7B8W0iXbQHmg=="
+    },
+    "set-blocking@2.0.0": {
+      "integrity": "sha512-KiKBS8AnWGEyLzofFfmvKwpdPzqiy16LvQfK3yv/fVH7Bj13/wl3JSR1J+rfgRE9q7xUJK4qvgS8raSOeLUehw=="
+    },
+    "string-width@2.1.1": {
+      "integrity": "sha512-nOqH59deCq9SRHlxq1Aw85Jnt4w6KvLKqWVik6oA9ZklXLNIOlqg4F2yrT1MVaTjAqvVwdfeZ7w7aCvJD7ugkw==",
+      "dependencies": [
+        "is-fullwidth-code-point@2.0.0",
+        "strip-ansi@4.0.0"
+      ]
+    },
+    "string-width@4.2.3": {
+      "integrity": "sha512-wKyQRQpjJ0sIp62ErSZdGsjMJWsap5oRNihHhu6G7JVO/9jIB6UyevL+tXuOqrng8j/cxKTWyWUwvSTriiZz/g==",
+      "dependencies": [
+        "emoji-regex",
+        "is-fullwidth-code-point@3.0.0",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "strip-ansi@4.0.0": {
+      "integrity": "sha512-4XaJ2zQdCzROZDivEVIDPkcQn8LMFSa8kj8Gxb/Lnwzv9A8VctNZ+lfivC/sV3ivW8ElJTERXZoPBRrZKkNKow==",
+      "dependencies": [
+        "ansi-regex@3.0.1"
+      ]
+    },
+    "strip-ansi@6.0.1": {
+      "integrity": "sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==",
+      "dependencies": [
+        "ansi-regex@5.0.1"
+      ]
+    },
+    "strip-final-newline@2.0.0": {
+      "integrity": "sha512-BrpvfNAE3dcvq7ll3xVumzjKjZQ5tI1sEUIKr3Uoks0XUl45St3FlatVqef9prk4jRDzhW6WZg+3bk93y6pLjA=="
+    },
+    "which-module@2.0.1": {
+      "integrity": "sha512-iBdZ57RDvnOR9AGBhML2vFZf7h8vmBjhoaZqODJBFWHVtKkDmKuHai3cx5PgVMrX5YDNp27AofYbAwctSS+vhQ=="
+    },
+    "wrap-ansi@6.2.0": {
+      "integrity": "sha512-r6lPcBGxZXlIcymEu7InxDMhdW0KDxpLgoFLcguasxCaJ/SOIZwINatK9KY/tf+ZrlywOKU0UDj3ATXUBfxJXA==",
+      "dependencies": [
+        "ansi-styles",
+        "string-width@4.2.3",
+        "strip-ansi@6.0.1"
+      ]
+    },
+    "y18n@4.0.3": {
+      "integrity": "sha512-JKhqTOwSrqNA1NY5lSztJ1GrBiUodLMmIZuLiDaMRJ+itFd+ABVE8XBjOvIWL+rSqNDC74LCSFmlb/U4UZ4hJQ=="
+    },
+    "yargs-parser@18.1.3": {
+      "integrity": "sha512-o50j0JeToy/4K6OZcaQmW6lyXXKhq7csREXcDwk2omFPJEwUNOVtJKvmDr9EI1fAJZUyZcRF7kxGBWmRXudrCQ==",
+      "dependencies": [
+        "camelcase",
+        "decamelize"
+      ]
+    },
+    "yargs@15.4.1": {
+      "integrity": "sha512-aePbxDmcYW++PaqBsJ+HYUFwCdv4LVvdnhBy78E57PIor8/OVvhMrADFFEDh8DHDFRv/O9i3lPhsENjO7QX0+A==",
+      "dependencies": [
+        "cliui",
+        "decamelize",
+        "find-up",
+        "get-caller-file",
+        "require-directory",
+        "require-main-filename",
+        "set-blocking",
+        "string-width@4.2.3",
+        "which-module",
+        "y18n",
+        "yargs-parser"
+      ]
+    }
+  },
+  "redirects": {
+    "https://deno.land/x/case/mod.ts": "https://deno.land/x/case@2.2.0/mod.ts"
+  },
+  "remote": {
+    "https://deno.land/x/case@2.2.0/camelCase.ts": "b9a4cf361a7c9740ecb75e00b5e2c006bd4e5d40e442d26c5f2760286fa66796",
+    "https://deno.land/x/case@2.2.0/constantCase.ts": "c698fc32f00cd267c1684b1d413d784260d7e7798f2bf506803e418497d839b5",
+    "https://deno.land/x/case@2.2.0/dotCase.ts": "03ae55d5635e6a4ca894a003d9297cd9cd283af2e7d761dd3de13663849a9423",
+    "https://deno.land/x/case@2.2.0/headerCase.ts": "3f6c8ab2ab30a88147326bce28a00d1189ec98ab61c83ab72ce79e852afddc4a",
+    "https://deno.land/x/case@2.2.0/lowerCase.ts": "d75eb55cadfa589f9f2a973924a8a209054477d9574da669410f4d817ab25b41",
+    "https://deno.land/x/case@2.2.0/lowerFirstCase.ts": "b001efbf2d715b53d066b22cdbf8eda7f99aa7108e3d12fb02f80d499bae93d9",
+    "https://deno.land/x/case@2.2.0/mod.ts": "28b0b1329c7b18730799ac05627a433d9547c04b9bfb429116247c60edecd97b",
+    "https://deno.land/x/case@2.2.0/normalCase.ts": "085c8b6f9d69283c8b86f2e504d43278c2be8b7e56a3ed8d4a5f395e398bdc29",
+    "https://deno.land/x/case@2.2.0/paramCase.ts": "a234c9c17dfbaddee647b6571c2c90e8f6530123fed26c4546f4063d67c1609f",
+    "https://deno.land/x/case@2.2.0/pascalCase.ts": "4b3ef0a68173871a821d306d4067e8f72d42aeeef1eea6aeab30af6bfa3d7427",
+    "https://deno.land/x/case@2.2.0/pathCase.ts": "330a34b4df365b0291d8e36158235340131730aae6f6add66962ed2d0fbead4a",
+    "https://deno.land/x/case@2.2.0/sentenceCase.ts": "b312cef147a13b58ffdf3c36bf55b33aa8322c91f4aa9b32318f3911bb92327f",
+    "https://deno.land/x/case@2.2.0/snakeCase.ts": "e5ac1e08532ca397aa3150a0a3255d59f63a186d934e5094a8ffd24cbca7f955",
+    "https://deno.land/x/case@2.2.0/swapCase.ts": "bb03742fcf613f733890680ceca1b39b65ed290f36a317fcd47edd517c4e0e1e",
+    "https://deno.land/x/case@2.2.0/titleCase.ts": "c287131ea2c955e67cdd5cf604de96d31a8e2813305759922b9ed27e3be354e7",
+    "https://deno.land/x/case@2.2.0/types.ts": "8e2bd6edaa27c0d1972c0d5b76698564740f37b4d3787d58d1fb5f48de611e61",
+    "https://deno.land/x/case@2.2.0/upperCase.ts": "6cca267bb04d098bf4abf21e42e60c3e68ede89b12e525643c6b6eff3e10de34",
+    "https://deno.land/x/case@2.2.0/upperFirstCase.ts": "b964c2d8d3a85c78cd35f609135cbde99d84b9522a21470336b5af80a37facbd",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseRegexp.ts": "7d9ff02aad4ab6429eeab7c7353f7bcdd6cc5909a8bd3dda97918c8bbb7621ae",
+    "https://deno.land/x/case@2.2.0/vendor/camelCaseUpperRegexp.ts": "292de54a698370f90adcdf95727993d09888b7f33d17f72f8e54ba75f7791787",
+    "https://deno.land/x/case@2.2.0/vendor/nonWordRegexp.ts": "c1a052629a694144b48c66b0175a22a83f4d61cb40f4e45293fc5d6b123f927e"
+  },
+  "workspace": {
+    "members": {
+      "sub1": {
+        "dependencies": [
+          "jsr:@std/cli@1.0.17",
+          "npm:cowsay@1.6.0"
+        ]
+      },
+      "sub2": {
+        "dependencies": [
+          "jsr:@luca/cases@1.0.0",
+          "jsr:@std/cli@1.0.17",
+          "npm:cowsay@1.6.0"
+        ]
+      }
+    }
+  }
+}
diff --git a/pkgs/test/build-deno-package/workspaces/sub1/deno.json b/pkgs/test/build-deno-package/workspaces/sub1/deno.json
new file mode 100644
index 000000000000..dc00086de60d
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub1/deno.json
@@ -0,0 +1,10 @@
+{
+    "tasks": {
+        "build": "deno run --allow-all main.ts"
+    },
+    "imports": {
+        "@std/cli": "jsr:@std/cli@1.0.17",
+        "cowsay": "npm:cowsay@1.6.0",
+        "cases": "https://deno.land/x/case@2.2.0/mod.ts"
+    }
+}
diff --git a/pkgs/test/build-deno-package/workspaces/sub1/main.ts b/pkgs/test/build-deno-package/workspaces/sub1/main.ts
new file mode 100644
index 000000000000..7164d1aeecba
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub1/main.ts
@@ -0,0 +1,13 @@
+import { say } from "cowsay";
+import { pascalCase } from "cases";
+import { parseArgs } from "@std/cli";
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+console.log(pascalCase(say({ text: flags.text })));
diff --git a/pkgs/test/build-deno-package/workspaces/sub2/deno.json b/pkgs/test/build-deno-package/workspaces/sub2/deno.json
new file mode 100644
index 000000000000..a7d350d391fc
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub2/deno.json
@@ -0,0 +1,10 @@
+{
+    "tasks": {
+        "build": "deno run --allow-all main.ts"
+    },
+    "imports": {
+        "@luca/cases": "jsr:@luca/cases@1.0.0",
+        "@std/cli": "jsr:@std/cli@1.0.17",
+        "cowsay": "npm:cowsay@1.6.0"
+    }
+}
diff --git a/pkgs/test/build-deno-package/workspaces/sub2/main.ts b/pkgs/test/build-deno-package/workspaces/sub2/main.ts
new file mode 100644
index 000000000000..cb1806f1bcd6
--- /dev/null
+++ b/pkgs/test/build-deno-package/workspaces/sub2/main.ts
@@ -0,0 +1,13 @@
+import { camelCase } from "@luca/cases";
+import { say } from "cowsay";
+import { parseArgs } from "@std/cli";
+
+const flags = parseArgs(Deno.args, {
+  string: ["text"],
+});
+
+if (!flags.text) {
+  throw "--text required but not specified";
+}
+
+console.log(camelCase(say({ text: flags.text })));
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 7804ea23b06e..6910141bf659 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -212,4 +212,6 @@ with pkgs;
   build-environment-info = callPackage ./build-environment-info { };
 
   rust-hooks = recurseIntoAttrs (callPackages ../build-support/rust/hooks/test { });
+
+  build-deno-package = callPackage ./build-deno-package { };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09c32d2f97c2..6453e52fd0fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3642,6 +3642,12 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
+  buildDenoPackage = callPackage ../build-support/deno/build-deno-package { };
+
+  inherit (callPackages ../build-support/deno/fetch-deno-deps { }) fetchDenoDeps;
+
+  denoHooks = callPackage ../build-support/deno/build-deno-package/hooks { };
+
   kcollectd = libsForQt5.callPackage ../tools/misc/kcollectd { };
 
   ktailctl = kdePackages.callPackage ../applications/networking/ktailctl { };
