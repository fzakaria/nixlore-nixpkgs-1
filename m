From: "Ota Mares" <1375307+omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scrypted: init at 0.127.0
Date: Tue, 14 Jan 2025 23:24:43 +0000
Message-ID: <373883.patch.dfabf1a00230@nixpkgs.nixlore.dev>
In-Reply-To: <373883@nixpkgs.nixlore.dev>
References: <373883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373883/commits/dfabf1a00230460115a387eddbd1e6c58dcf5fdd
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrypted/hooks.nix          |  24 ++++
 pkgs/by-name/sc/scrypted/npm-config-hook.sh | 126 ++++++++++++++++++++
 pkgs/by-name/sc/scrypted/package.nix        |  55 +++++++++
 3 files changed, 205 insertions(+)
 create mode 100644 pkgs/by-name/sc/scrypted/hooks.nix
 create mode 100644 pkgs/by-name/sc/scrypted/npm-config-hook.sh
 create mode 100644 pkgs/by-name/sc/scrypted/package.nix

diff --git a/pkgs/by-name/sc/scrypted/hooks.nix b/pkgs/by-name/sc/scrypted/hooks.nix
new file mode 100644
index 000000000000..8925255ae9af
--- /dev/null
+++ b/pkgs/by-name/sc/scrypted/hooks.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  srcOnly,
+  makeSetupHook,
+  nodejs,
+  jq,
+  prefetch-npm-deps,
+  diffutils,
+}:
+
+{
+  customConfigHook = makeSetupHook {
+    name = "custom-npm-config-hook";
+    substitutions = {
+      nodeSrc = srcOnly nodejs;
+      nodeGyp = "${nodejs}/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js";
+      diff = "${diffutils}/bin/diff";
+      jq = "${jq}/bin/jq";
+      prefetchNpmDeps = "${prefetch-npm-deps}/bin/prefetch-npm-deps";
+      nodeVersion = nodejs.version;
+      nodeVersionMajor = lib.versions.major nodejs.version;
+    };
+  } ./npm-config-hook.sh;
+}
diff --git a/pkgs/by-name/sc/scrypted/npm-config-hook.sh b/pkgs/by-name/sc/scrypted/npm-config-hook.sh
new file mode 100644
index 000000000000..0516252c351b
--- /dev/null
+++ b/pkgs/by-name/sc/scrypted/npm-config-hook.sh
@@ -0,0 +1,126 @@
+# shellcheck shell=bash
+
+npmConfigHook() {
+    echo "Executing npmConfigHook"
+
+    # Use npm patches in the nodejs package
+    export NIX_NODEJS_BUILDNPMPACKAGE=1
+    export prefetchNpmDeps="@prefetchNpmDeps@"
+
+    if [ -n "${npmRoot-}" ]; then
+      pushd "$npmRoot"
+    fi
+
+    echo "Configuring npm"
+
+    export HOME="$TMPDIR"
+    export npm_config_nodedir="@nodeSrc@"
+    export npm_config_node_gyp="@nodeGyp@"
+
+    if [ -z "${npmDeps-}" ]; then
+        echo
+        echo "ERROR: no dependencies were specified"
+        echo 'Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.'
+        echo
+
+        exit 1
+    fi
+
+    local -r cacheLockfile="$npmDeps/package-lock.json"
+    local -r srcLockfile="$PWD/package-lock.json"
+
+    echo "Validating consistency between $srcLockfile and $cacheLockfile"
+
+    if ! @diff@ "$srcLockfile" "$cacheLockfile"; then
+      # If the diff failed, first double-check that the file exists, so we can
+      # give a friendlier error msg.
+      if ! [ -e "$srcLockfile" ]; then
+        echo
+        echo "ERROR: Missing package-lock.json from src. Expected to find it at: $srcLockfile"
+        echo "Hint: You can copy a vendored package-lock.json file via postPatch."
+        echo
+
+        exit 1
+      fi
+
+      if ! [ -e "$cacheLockfile" ]; then
+        echo
+        echo "ERROR: Missing lockfile from cache. Expected to find it at: $cacheLockfile"
+        echo
+
+        exit 1
+      fi
+
+      echo
+      echo "ERROR: npmDepsHash is out of date"
+      echo
+      echo "The package-lock.json in src is not the same as the in $npmDeps."
+      echo
+      echo "To fix the issue:"
+      echo '1. Use `lib.fakeHash` as the npmDepsHash value'
+      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+      echo "3. Copy the 'got: sha256-' value back into the npmDepsHash field"
+      echo
+
+      exit 1
+    fi
+
+    export CACHE_MAP_PATH="$TMP/MEOW"
+    @prefetchNpmDeps@ --map-cache
+
+    @prefetchNpmDeps@ --fixup-lockfile "$srcLockfile"
+
+    local cachePath
+
+    if [ -z "${makeCacheWritable-}" ]; then
+        cachePath="$npmDeps"
+    else
+        echo "Making cache writable"
+        cp -r "$npmDeps" "$TMPDIR/cache"
+        chmod -R 700 "$TMPDIR/cache"
+        cachePath="$TMPDIR/cache"
+    fi
+
+    npm config set cache "$cachePath"
+    npm config set offline true
+    npm config set progress false
+
+    echo "Installing dependencies"
+
+    if ! npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+        echo
+        echo "ERROR: npm failed to install dependencies"
+        echo
+        echo "Here are a few things you can try, depending on the error:"
+        echo '1. Set `makeCacheWritable = true`'
+        echo "  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error."
+        echo '2. Set `npmFlags = [ "--legacy-peer-deps" ]`'
+        echo
+
+        exit 1
+    fi
+
+    patchShebangs node_modules
+
+    # npm rebuild currently fails due to issues with node-addon-api.
+    # See https://github.com/NixOS/nixpkgs/issues/372605.
+    # The inability to build the @scrypted/node-pty npm package prevents scrypted's
+    # terminal feature from functioning, while all other features remain available.
+    # Although I don't view this as a downside, as terminal access through a Node
+    # app could be considered a security risk.
+
+    # npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+
+    patchShebangs node_modules
+
+    rm "$CACHE_MAP_PATH"
+    unset CACHE_MAP_PATH
+
+    if [ -n "${npmRoot-}" ]; then
+      popd
+    fi
+
+    echo "Finished npmConfigHook"
+}
+
+postPatchHooks+=(npmConfigHook)
diff --git a/pkgs/by-name/sc/scrypted/package.nix b/pkgs/by-name/sc/scrypted/package.nix
new file mode 100644
index 000000000000..a2d27c141f15
--- /dev/null
+++ b/pkgs/by-name/sc/scrypted/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_20,
+  callPackage,
+  nix-update-script
+}:
+let
+  npmHooks = callPackage ./hooks.nix { };
+  nodejs = nodejs_20;
+in
+(buildNpmPackage.override { inherit nodejs; }) rec {
+  pname = "scrypted";
+  version = "0.127.1";
+
+  src = fetchFromGitHub {
+    owner = "koush";
+    repo = "scrypted";
+    tag = "v${version}";
+    hash = "sha256-I/EFvv2JClX96mTZsYx/1lYI+N0CzmJSKrgN42VtYqU=";
+  };
+
+  npmDepsHash = "sha256-M6go8LEIB2W6/Alqj1LAQVj99eNbeuXBCYlueL5xcLk=";
+
+  # A custom npm hook is required to skip the npm rebuild phase
+  npmConfigHook = npmHooks.customConfigHook;
+
+  sourceRoot = "${src.name}/server";
+
+  nativeBuildInputs = [
+    nodejs
+  ];
+
+  makeWrapperArgs = [ "--set NODE_ENV production" ];
+
+  postInstall = ''
+    cp ${
+      lib.escapeShellArg (builtins.toFile "install.json" (builtins.toJSON { inherit version; }))
+    } $out/install.json
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = ''
+      Scrypted is a high performance home video integration platform and NVR with smart detections.
+    '';
+    mainProgram = "scrypted-serve";
+    homepage = "https://github.com/koush/scrypted";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    # maintainers = lib.maintainers [ ];
+  };
+}
