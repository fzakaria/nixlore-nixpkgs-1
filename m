From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typesense: Migrate to by-name
Date: Tue, 25 Mar 2025 13:42:19 +0000
Message-ID: <393079.patch.a5e6175e0f03@nixpkgs.nixlore.dev>
In-Reply-To: <393079@nixpkgs.nixlore.dev>
References: <393079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393079/commits/a5e6175e0f03c141ba046e3b7a42b1ce844b9fe8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesense/package.nix      | 66 ++++++++++++++++++++++
 pkgs/by-name/ty/typesense/sources.json     | 21 +++++++
 pkgs/by-name/ty/typesense/update.sh        | 43 ++++++++++++++
 pkgs/servers/search/typesense/default.nix  | 66 ----------------------
 pkgs/servers/search/typesense/sources.json | 21 -------
 pkgs/servers/search/typesense/update.sh    | 43 --------------
 pkgs/top-level/all-packages.nix            | 10 +++-
 7 files changed, 137 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/by-name/ty/typesense/package.nix
 create mode 100644 pkgs/by-name/ty/typesense/sources.json
 create mode 100755 pkgs/by-name/ty/typesense/update.sh
 delete mode 100644 pkgs/servers/search/typesense/default.nix
 delete mode 100644 pkgs/servers/search/typesense/sources.json
 delete mode 100755 pkgs/servers/search/typesense/update.sh

diff --git a/pkgs/by-name/ty/typesense/package.nix b/pkgs/by-name/ty/typesense/package.nix
new file mode 100644
index 000000000000..5558ef38ad5e
--- /dev/null
+++ b/pkgs/by-name/ty/typesense/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  nixosTests,
+}:
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  sources = lib.importJSON ./sources.json;
+  platform = sources.platforms.${system} or throwSystem;
+  inherit (sources) version;
+  inherit (platform) arch hash;
+in
+stdenv.mkDerivation {
+  pname = "typesense";
+  inherit version;
+  src = fetchurl {
+    url = "https://dl.typesense.org/releases/${version}/typesense-server-${version}-${arch}.tar.gz";
+    inherit hash;
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  # The tar.gz contains no subdirectory
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $sourceRoot/typesense-server $out/bin
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) typesense; };
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    homepage = "https://typesense.org";
+    description = "Typesense is a fast, typo-tolerant search engine for building delightful search experiences";
+    mainProgram = "typesense-server";
+    license = licenses.gpl3;
+    # There has been an attempt at building this from source, which were deemed
+    # unfeasible at the time of writing this (July 2023) for the following reasons.
+    # - Pre 0.25 would have been possible, but typesense has switched to bazel for 0.25+,
+    #   so the build would break immediately next version
+    # - The new bazel build has many issues, only some of which were fixable:
+    #   - preBuild requires export LANG="C.UTF-8", since onxxruntime contains a
+    #     unicode file path that is handled incorrectly and otherwise leads to a build failure
+    #   - bazel downloads extensions to the build systems at build time which have
+    #     invalid shebangs that need to be fixed by patching rules_foreign_cc through
+    #     bazel (so a patch in nix that adds a patch to the bazel WORKSPACE)
+    #   - WORKSPACE has to be patched to use system cmake and ninja instead of downloaded toolchains
+    #   - The cmake dependencies that are pulled in via bazel at build time will
+    #     try to download stuff via cmake again, which is not possible in the sandbox.
+    #     This is where I stopped trying for now.
+    # XXX: retry once typesense has officially released their bazel based build.
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with maintainers; [ oddlama ];
+  };
+}
diff --git a/pkgs/by-name/ty/typesense/sources.json b/pkgs/by-name/ty/typesense/sources.json
new file mode 100644
index 000000000000..454f46bd735b
--- /dev/null
+++ b/pkgs/by-name/ty/typesense/sources.json
@@ -0,0 +1,21 @@
+{
+  "version": "28.0",
+  "platforms": {
+    "aarch64-linux": {
+      "arch": "linux-arm64",
+      "hash": "sha256-+AVv43GCrsGrDL/8AGnHU81AqEhdfRDgX5rrU5o5YY8="
+    },
+    "x86_64-linux": {
+      "arch": "linux-amd64",
+      "hash": "sha256-7ISKyNRR5I/2lOaQgt3g1K0UqBaU+fRMuUipBJZKPrE="
+    },
+    "x86_64-darwin": {
+      "arch": "darwin-amd64",
+      "hash": "sha256-uJzPp1dvoZxaGtuxRCKMAqM7+pe+d1S5rdnHlcfFFX0="
+    },
+    "aarch64-darwin": {
+      "arch": "darwin-arm64",
+      "hash": "sha256-q+uOfNsyao8r2wea49vX8hJWWQYZdOfk7pB0e531FDA="
+    }
+  }
+}
diff --git a/pkgs/by-name/ty/typesense/update.sh b/pkgs/by-name/ty/typesense/update.sh
new file mode 100755
index 000000000000..3dec74232f46
--- /dev/null
+++ b/pkgs/by-name/ty/typesense/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-prefetch common-updater-scripts nix coreutils
+# shellcheck shell=bash
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+old_version=$(jq -r ".version" sources.json || echo -n "0.0.1")
+version=$(curl -s "https://api.github.com/repos/typesense/typesense/releases/latest" | jq -r ".tag_name")
+version="${version#v}"
+
+if [[ "$old_version" == "$version" ]]; then
+    echo "Already up to date!"
+    exit 0
+fi
+
+declare -A platforms=(
+    [aarch64-linux]="linux-arm64"
+    [aarch64-darwin]="darwin-arm64"
+    [x86_64-darwin]="darwin-amd64"
+    [x86_64-linux]="linux-amd64"
+)
+
+sources_tmp="$(mktemp)"
+cat <<EOF > "$sources_tmp"
+{
+  "version": "$version",
+  "platforms": {}
+}
+EOF
+
+for platform in "${!platforms[@]}"; do
+    arch="${platforms[$platform]}"
+    url="https://dl.typesense.org/releases/${version}/typesense-server-${version}-${arch}.tar.gz"
+    sha256hash="$(nix-prefetch-url --type sha256 "$url")"
+    hash="$(nix hash to-sri --type sha256 "$sha256hash")"
+    echo "$(jq --arg arch "$arch" \
+      --arg platform "$platform" \
+      --arg hash "$hash" \
+      '.platforms += {($platform): {arch: $arch, hash: $hash}}' \
+      "$sources_tmp")" > "$sources_tmp"
+done
+
+cp "$sources_tmp" sources.json
diff --git a/pkgs/servers/search/typesense/default.nix b/pkgs/servers/search/typesense/default.nix
deleted file mode 100644
index 5558ef38ad5e..000000000000
--- a/pkgs/servers/search/typesense/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  nixosTests,
-}:
-let
-  inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "Unsupported system: ${system}";
-
-  sources = lib.importJSON ./sources.json;
-  platform = sources.platforms.${system} or throwSystem;
-  inherit (sources) version;
-  inherit (platform) arch hash;
-in
-stdenv.mkDerivation {
-  pname = "typesense";
-  inherit version;
-  src = fetchurl {
-    url = "https://dl.typesense.org/releases/${version}/typesense-server-${version}-${arch}.tar.gz";
-    inherit hash;
-  };
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook
-  ];
-
-  # The tar.gz contains no subdirectory
-  sourceRoot = ".";
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp $sourceRoot/typesense-server $out/bin
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests) typesense; };
-    updateScript = ./update.sh;
-  };
-
-  meta = with lib; {
-    homepage = "https://typesense.org";
-    description = "Typesense is a fast, typo-tolerant search engine for building delightful search experiences";
-    mainProgram = "typesense-server";
-    license = licenses.gpl3;
-    # There has been an attempt at building this from source, which were deemed
-    # unfeasible at the time of writing this (July 2023) for the following reasons.
-    # - Pre 0.25 would have been possible, but typesense has switched to bazel for 0.25+,
-    #   so the build would break immediately next version
-    # - The new bazel build has many issues, only some of which were fixable:
-    #   - preBuild requires export LANG="C.UTF-8", since onxxruntime contains a
-    #     unicode file path that is handled incorrectly and otherwise leads to a build failure
-    #   - bazel downloads extensions to the build systems at build time which have
-    #     invalid shebangs that need to be fixed by patching rules_foreign_cc through
-    #     bazel (so a patch in nix that adds a patch to the bazel WORKSPACE)
-    #   - WORKSPACE has to be patched to use system cmake and ninja instead of downloaded toolchains
-    #   - The cmake dependencies that are pulled in via bazel at build time will
-    #     try to download stuff via cmake again, which is not possible in the sandbox.
-    #     This is where I stopped trying for now.
-    # XXX: retry once typesense has officially released their bazel based build.
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with maintainers; [ oddlama ];
-  };
-}
diff --git a/pkgs/servers/search/typesense/sources.json b/pkgs/servers/search/typesense/sources.json
deleted file mode 100644
index 454f46bd735b..000000000000
--- a/pkgs/servers/search/typesense/sources.json
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  "version": "28.0",
-  "platforms": {
-    "aarch64-linux": {
-      "arch": "linux-arm64",
-      "hash": "sha256-+AVv43GCrsGrDL/8AGnHU81AqEhdfRDgX5rrU5o5YY8="
-    },
-    "x86_64-linux": {
-      "arch": "linux-amd64",
-      "hash": "sha256-7ISKyNRR5I/2lOaQgt3g1K0UqBaU+fRMuUipBJZKPrE="
-    },
-    "x86_64-darwin": {
-      "arch": "darwin-amd64",
-      "hash": "sha256-uJzPp1dvoZxaGtuxRCKMAqM7+pe+d1S5rdnHlcfFFX0="
-    },
-    "aarch64-darwin": {
-      "arch": "darwin-arm64",
-      "hash": "sha256-q+uOfNsyao8r2wea49vX8hJWWQYZdOfk7pB0e531FDA="
-    }
-  }
-}
diff --git a/pkgs/servers/search/typesense/update.sh b/pkgs/servers/search/typesense/update.sh
deleted file mode 100755
index 3dec74232f46..000000000000
--- a/pkgs/servers/search/typesense/update.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-prefetch common-updater-scripts nix coreutils
-# shellcheck shell=bash
-set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-old_version=$(jq -r ".version" sources.json || echo -n "0.0.1")
-version=$(curl -s "https://api.github.com/repos/typesense/typesense/releases/latest" | jq -r ".tag_name")
-version="${version#v}"
-
-if [[ "$old_version" == "$version" ]]; then
-    echo "Already up to date!"
-    exit 0
-fi
-
-declare -A platforms=(
-    [aarch64-linux]="linux-arm64"
-    [aarch64-darwin]="darwin-arm64"
-    [x86_64-darwin]="darwin-amd64"
-    [x86_64-linux]="linux-amd64"
-)
-
-sources_tmp="$(mktemp)"
-cat <<EOF > "$sources_tmp"
-{
-  "version": "$version",
-  "platforms": {}
-}
-EOF
-
-for platform in "${!platforms[@]}"; do
-    arch="${platforms[$platform]}"
-    url="https://dl.typesense.org/releases/${version}/typesense-server-${version}-${arch}.tar.gz"
-    sha256hash="$(nix-prefetch-url --type sha256 "$url")"
-    hash="$(nix hash to-sri --type sha256 "$sha256hash")"
-    echo "$(jq --arg arch "$arch" \
-      --arg platform "$platform" \
-      --arg hash "$hash" \
-      '.platforms += {($platform): {arch: $arch, hash: $hash}}' \
-      "$sources_tmp")" > "$sources_tmp"
-done
-
-cp "$sources_tmp" sources.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1319f5d2667..744362d2d549 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1131,6 +1131,8 @@ with pkgs;
 
   yarn-lock-converter = callPackage ../tools/package-management/yarn-lock-converter { };
 
+  archi = callPackage ../tools/misc/archi { };
+
   breitbandmessung = callPackage ../applications/networking/breitbandmessung {
     electron = electron_34;
   };
@@ -1476,7 +1478,7 @@ with pkgs;
     inherit (libsForQt5) libqtpas wrapQtAppsHook;
   };
 
-  krusader = kdePackages.callPackage ../applications/file-managers/krusader { };
+  krusader = libsForQt5.callPackage ../applications/file-managers/krusader { };
 
   mc = callPackage ../applications/file-managers/mc {
     inherit (darwin) autoSignDarwinBinariesHook;
@@ -5156,8 +5158,6 @@ with pkgs;
 
   twurl = callPackage ../tools/misc/twurl { };
 
-  typesense = callPackage ../servers/search/typesense { };
-
   ubidump = python3Packages.callPackage ../tools/filesystems/ubidump { };
 
   ubpm = libsForQt5.callPackage ../applications/misc/ubpm { };
@@ -11662,6 +11662,10 @@ with pkgs;
 
   sickgear = callPackage ../servers/sickbeard/sickgear.nix { };
 
+  snipe-it = callPackage ../by-name/sn/snipe-it/package.nix {
+    php = php84;
+  };
+
   spacecookie =
     haskell.lib.compose.justStaticExecutables haskellPackages.spacecookie;
 
