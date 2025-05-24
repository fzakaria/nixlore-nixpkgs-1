From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spyglassmc-language-server: init at 0.4.44
Date: Sat, 24 May 2025 23:55:00 +0000
Message-ID: <410665.patch.ca9179ea9e7e@nixpkgs.nixlore.dev>
In-Reply-To: <410665@nixpkgs.nixlore.dev>
References: <410665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410665/commits/ca9179ea9e7ebd53123e63b1e467544c15e32259
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hooks/npm-install-hook.sh                 | 24 ++++++++-
 .../no/nodejsInstallExecutables/hook.sh       |  2 +-
 pkgs/by-name/no/nodejsInstallManuals/hook.sh  |  2 +-
 .../sp/spyglassmc-language-server/package.nix | 52 +++++++++++++++++++
 4 files changed, 76 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/sp/spyglassmc-language-server/package.nix

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index d495caf2d048..703c11771401 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -5,14 +5,15 @@ npmInstallHook() {
 
     runHook preInstall
 
-    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
+    local -r packageName="$(@jq@ --raw-output '.name' "${npmWorkspace-.}/package.json")"
+    local -r packageOut="$out/lib/node_modules/$packageName"
 
     # `npm pack` writes to cache so temporarily override it
     while IFS= read -r file; do
         local dest="$packageOut/$(dirname "$file")"
         mkdir -p "$dest"
         cp "${npmWorkspace-.}/$file" "$dest"
-    done < <(@jq@ --raw-output '.[0].files | map(.path | select(. | startswith("node_modules/") | not)) | join("\n")' <<< "$(npm_config_cache="$HOME/.npm" npm pack --json --dry-run --loglevel=warn --no-foreground-scripts ${npmWorkspace+--workspace=$npmWorkspace} $npmPackFlags "${npmPackFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}")")
+    done < <(@jq@ --raw-output '.[0].files | map(.path | select(. | startswith("node_modules/") | not)) | .[]' <<< "$(npm_config_cache="$HOME/.npm" npm pack --json --dry-run --loglevel=warn --no-foreground-scripts ${npmWorkspace+--workspace=$npmWorkspace} $npmPackFlags "${npmPackFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}")")
 
     nodejsInstallExecutables "${npmWorkspace-.}/package.json"
 
@@ -36,6 +37,25 @@ npmInstallHook() {
 
         find node_modules -maxdepth 1 -type d -empty -delete
 
+        # FIXME: after npm prune so the workspace package doesn't get turned back into a symlink
+        find node_modules -type l | while read -r link; do
+            target=$(readlink -f "$link")
+            if [ -e "$target" ]; then
+                if [[ "$link" == "node_modules/$packageName" ]]; then
+                    echo "❌ Removing symlink to self: $link"
+                    rm "$link"
+                elif [[ "$target" == *"/node_modules/"* ]]; then
+                    echo "✅ Keeping internal symlink: $link → $target"
+                else
+                    echo "📦 Dereferencing external symlink: $link → $target"
+                    rm "$link"
+                    cp -r "$target" "$link"
+                fi
+            else
+                echo "⚠️ Skipping broken symlink: $link"
+            fi
+        done
+
         cp -r node_modules "$nodeModulesPath"
     fi
 
diff --git a/pkgs/by-name/no/nodejsInstallExecutables/hook.sh b/pkgs/by-name/no/nodejsInstallExecutables/hook.sh
index ab2a8e372da4..6f612847315d 100644
--- a/pkgs/by-name/no/nodejsInstallExecutables/hook.sh
+++ b/pkgs/by-name/no/nodejsInstallExecutables/hook.sh
@@ -3,7 +3,7 @@
 nodejsInstallExecutables() {
     local -r packageJson="${1-./package.json}"
 
-    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
+    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' "$packageJson")"
 
     # Based on code from Python's buildPythonPackage wrap.sh script, for
     # supporting both the case when makeWrapperArgs is an array and a
diff --git a/pkgs/by-name/no/nodejsInstallManuals/hook.sh b/pkgs/by-name/no/nodejsInstallManuals/hook.sh
index f0ff209c6226..e3752b01dc7e 100644
--- a/pkgs/by-name/no/nodejsInstallManuals/hook.sh
+++ b/pkgs/by-name/no/nodejsInstallManuals/hook.sh
@@ -3,7 +3,7 @@
 nodejsInstallManuals() {
     local -r packageJson="${1-./package.json}"
 
-    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
+    local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' "$packageJson")"
 
     while IFS= read -r man; do
         installManPage "$packageOut/$man"
diff --git a/pkgs/by-name/sp/spyglassmc-language-server/package.nix b/pkgs/by-name/sp/spyglassmc-language-server/package.nix
new file mode 100644
index 000000000000..e6e19a863450
--- /dev/null
+++ b/pkgs/by-name/sp/spyglassmc-language-server/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  python3,
+  npm-lockfile-fix,
+  pkg-config,
+  libsecret,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "spyglassmc-language-server";
+  version = "0.4.43"; # `jq -r '."language-server".released.version' .packages.json`
+
+  # TODO: is it an issue that result/lib/node_modules/@spyglassmc/language-server/package.json contains 0.1.0-PLACEHOLDER ?
+
+  src = fetchFromGitHub {
+    owner = "SpyglassMC";
+    repo = "Spyglass";
+
+    rev = "v2025.7.14+95eceb"; # the Git tags are atomically added with new versions of packages
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} -r $out/package-lock.json
+    '';
+    hash = "sha256-KK1Wzbq4yB5id2xUB7GvV/t7WT5AaGfWf1t1lRbybhw=";
+  };
+
+  npmDepsHash = "sha256-0xjjRqCjaLL6YAgNE5X5wDCL7C+E/ssZ4qFZ+Ey/Wmg=";
+
+  npmWorkspace = "packages/language-server";
+
+  # TODO: make this work!
+  # 408 MiB -> 1.7 MiB ???
+  # outside Nix 408 MiB -> 41 MiB after prune
+  #npmInstallFlags = [ "--workspace=${finalAttrs.npmWorkspace}" ];
+
+  nativeBuildInputs = [
+    (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
+
+    pkg-config
+  ];
+  buildInputs = [
+    libsecret # Used by keytar
+  ];
+
+  meta = {
+    homepage = "https://github.com/SpyglassMC/Spyglass";
+    description = "Development tools for vanilla Minecraft: Java Edition data pack developers";
+    maintainers = with lib.maintainers; [ axka ];
+    license = lib.licenses.mit;
+    mainProgram = "spyglassmc-language-server";
+  };
+})
