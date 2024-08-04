From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi-unwrapped: auto update cargo.lock
Date: Sun, 04 Aug 2024 15:34:31 +0000
Message-ID: <332269.patch.82012fc866cc@nixpkgs.nixlore.dev>
In-Reply-To: <332269@nixpkgs.nixlore.dev>
References: <332269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332269/commits/82012fc866cc854c430afd18b6b3de1061321fa8
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi-unwrapped/package.nix    |   2 +-
 pkgs/by-name/ya/yazi-unwrapped/update.sh      |  41 -------
 .../ya/yazi-unwrapped/update/sgconfig.nix     |  31 ++++++
 .../ya/yazi-unwrapped/update/update.sh        | 100 ++++++++++++++++++
 4 files changed, 132 insertions(+), 42 deletions(-)
 delete mode 100755 pkgs/by-name/ya/yazi-unwrapped/update.sh
 create mode 100644 pkgs/by-name/ya/yazi-unwrapped/update/sgconfig.nix
 create mode 100755 pkgs/by-name/ya/yazi-unwrapped/update/update.sh

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index ab37c3c141c6..4cf5c5d82c17 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
     install -Dm444 assets/logo.png $out/share/pixmaps/yazi.png
   '';
 
-  passthru.updateScript.command = [ ./update.sh ];
+  passthru.updateScript.command = [ ./update/update.sh ];
 
   meta = {
     description = "Blazing fast terminal file manager written in Rust, based on async I/O";
diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
deleted file mode 100755
index e87b94dfc241..000000000000
--- a/pkgs/by-name/ya/yazi-unwrapped/update.sh
+++ /dev/null
@@ -1,41 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts nix-prefetch
-
-set -eux
-
-NIXPKGS_DIR="$PWD"
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-
-# Get latest release
-YAZI_RELEASE=$(
-    curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-        https://api.github.com/repos/sxyazi/yazi/releases/latest
-)
-
-# Get release information
-latestBuildDate=$(echo "$YAZI_RELEASE" | jq -r ".published_at")
-latestVersion=$(echo "$YAZI_RELEASE" | jq -r ".tag_name")
-
-latestBuildDate="${latestBuildDate%T*}" # remove the timestamp and get the date
-latestVersion="${latestVersion:1}"      # remove first char 'v'
-
-oldVersion=$(nix eval --raw -f "$NIXPKGS_DIR" yazi-unwrapped.version)
-
-if [[ "$oldVersion" == "$latestVersion" ]]; then
-    echo "Yazi is up-to-date: ${oldVersion}"
-    exit 0
-fi
-
-echo "Updating Yazi"
-
-# Version
-update-source-version yazi-unwrapped "${latestVersion}"
-
-pushd "$SCRIPT_DIR"
-# Build date
-sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' package.nix
-
-# Hashes
-cargoHash=$(nix-prefetch "{ sha256 }: (import $NIXPKGS_DIR {}).yazi-unwrapped.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
-sed -i -E 's#\bcargoHash = ".*?"#cargoHash = "'"$cargoHash"'"#' package.nix
-popd
diff --git a/pkgs/by-name/ya/yazi-unwrapped/update/sgconfig.nix b/pkgs/by-name/ya/yazi-unwrapped/update/sgconfig.nix
new file mode 100644
index 000000000000..bbafb9621d17
--- /dev/null
+++ b/pkgs/by-name/ya/yazi-unwrapped/update/sgconfig.nix
@@ -0,0 +1,31 @@
+{ pkgs, cargoHashOrLock }:
+
+let
+  sgconfigYml = (pkgs.formats.yaml { }).generate "sgconfig.yml" {
+    ruleDirs = [ "rules" ];
+    customLanguages.nix = {
+      libraryPath = "${pkgs.tree-sitter-grammars.tree-sitter-nix}/parser";
+      extensions = [ "nix" ];
+    };
+  };
+  ruleYml = (pkgs.formats.yaml { }).generate "cargoHashOrLock.yml" {
+    id = "cargo-hash-or-lock";
+    language = "nix";
+    files = [ "./package.nix" ];
+    rule = {
+      kind = "binding";
+      regex = "cargoHash\\s*=|cargoLock\\s*=";
+    };
+    fix = cargoHashOrLock;
+  };
+in
+pkgs.stdenvNoCC.mkDerivation {
+  name = "sgconfig";
+  src = pkgs.emptyDirectory;
+  installPhase = ''
+    mkdir -p $out
+    cp '${sgconfigYml}' $out/sgconfig.yml
+    mkdir -p $out/rules
+    cp '${ruleYml}' $out/rules/cargoHash.yml
+  '';
+}
diff --git a/pkgs/by-name/ya/yazi-unwrapped/update/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update/update.sh
new file mode 100755
index 000000000000..0aa7a4e0d881
--- /dev/null
+++ b/pkgs/by-name/ya/yazi-unwrapped/update/update.sh
@@ -0,0 +1,100 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts yq-go trurl nix-prefetch ast-grep git
+
+set -euxo pipefail
+
+NIXPKGS_DIR="$PWD"
+SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+
+# Get latest release
+YAZI_RELEASE=$(
+    curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+        https://api.github.com/repos/sxyazi/yazi/releases/latest
+)
+
+# Get release information
+latestBuildDate=$(echo "$YAZI_RELEASE" | jq -r ".published_at")
+tagName=$(echo "$YAZI_RELEASE" | jq -r ".tag_name")
+
+latestBuildDate="${latestBuildDate%T*}" # remove the timestamp and get the date
+latestVersion="${tagName:1}"            # remove first char 'v'
+
+oldVersion=$(nix eval --raw -f "$NIXPKGS_DIR" yazi-unwrapped.version)
+
+if [[ "$oldVersion" == "$latestVersion" ]]; then
+    echo "Yazi is up-to-date: ${oldVersion}"
+    exit 0
+fi
+
+echo "Updating Yazi"
+
+# Version
+update-source-version yazi-unwrapped "${latestVersion}"
+
+pushd "$SCRIPT_DIR/.."
+# Build date
+sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' package.nix
+
+# Cargo.lock
+curl -L -o 'Cargo.lock' "https://raw.githubusercontent.com/sxyazi/yazi/$tagName/Cargo.lock"
+gitPackages=$(yq eval '[.package[] | select(.source == "git+*") | pick(["name", "version", "source"])]' Cargo.lock --input-format toml --output-format json | jq -c '.[]')
+
+if [[ -n "$gitPackages" ]]; then
+    # Has git packages, use cargoLock
+    # Fetch git packages hashes
+    declare -A packageHashs
+    for gitPackage in $gitPackages; do
+        packageKey=$(echo "$gitPackage" | jq -r '.name + "-" + .version')
+
+        # https://github.com/NixOS/nixpkgs/blob/8fea621314ee47610b2e451b28569351021907cf/pkgs/build-support/rust/import-cargo-lock.nix#L32
+        gitSource=$(echo "$gitPackage" | jq -r '.source')
+        gitSourceUrl=$(trurl --url "${gitSource#git+}" --get '{scheme}://{host}{path}')
+        gitSourceFragment=$(trurl --url "${gitSource#git+}" --get '{fragment}')
+        packageHash=$(nix-prefetch fetchgit --url "$gitSourceUrl" --rev "$gitSourceFragment")
+
+        packageHashs["$packageKey"]="$packageHash"
+    done
+
+    # Generate cargoLock parameters
+    cargoLockLines=$(
+        cat <<END
+cargoLock = {
+  lockFile = ./Cargo.lock;
+  outputHashes = {
+END
+    )
+    for packageName in "${!packageHashs[@]}"; do
+        cargoLockLines=$(
+            cat <<END
+$cargoLockLines
+    "$packageName" = "${packageHashs[$packageName]}";
+END
+        )
+    done
+    cargoLockLines=$(
+        cat <<END
+$cargoLockLines
+  };
+};
+END
+    )
+
+    # Update package.nix
+    sgconfigDir=$(nix-build ./update/sgconfig.nix --arg pkgs "(import $NIXPKGS_DIR {})" --argstr cargoHashOrLock "$cargoLockLines" --no-out-link)
+    sg scan --config "$sgconfigDir/sgconfig.yml" --update-all
+    git add 'Cargo.lock'
+else
+    # No git packages, use cargoHash
+    # Remove existed cargoLock parameters to avoid the error of https://github.com/NixOS/nixpkgs/blob/8fea621314ee47610b2e451b28569351021907cf/pkgs/build-support/rust/import-cargo-lock.nix#L86
+    sgconfigDir=$(nix-build ./update/sgconfig.nix --arg pkgs "(import $NIXPKGS_DIR {})" --argstr cargoHashOrLock "cargoHash = \"\";" --no-out-link)
+    sg scan --config "$sgconfigDir/sgconfig.yml" --update-all
+
+    # Fetch cargoHash
+    cargoHash=$(nix-prefetch "{ sha256 }: (import $NIXPKGS_DIR {}).yazi-unwrapped.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
+    # Update package.nix
+    sgconfigDir=$(nix-build ./update/sgconfig.nix --arg pkgs "(import $NIXPKGS_DIR {})" --argstr cargoHashOrLock "cargoHash = \"$cargoHash\";" --no-out-link)
+    sg scan --config "$sgconfigDir/sgconfig.yml" --update-all
+    rm 'Cargo.lock'
+fi
+
+popd
