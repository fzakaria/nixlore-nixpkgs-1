From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] viddy: migrate to pkgs/by-name
Date: Wed, 02 Oct 2024 14:48:32 +0000
Message-ID: <345945.patch.e16e11cd2000@nixpkgs.nixlore.dev>
In-Reply-To: <345945@nixpkgs.nixlore.dev>
References: <345945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345945/commits/e16e11cd20004c948463c963ea7b128a323be925
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/vi/viddy/package.nix | 39 +++++++++++++++++++++++++++
 pkgs/by-name/vi/viddy/update.sh   | 44 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/viddy/default.nix | 39 ---------------------------
 pkgs/tools/misc/viddy/update.sh   | 44 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 5 files changed, 83 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/vi/viddy/package.nix
 create mode 100755 pkgs/by-name/vi/viddy/update.sh
 delete mode 100644 pkgs/tools/misc/viddy/default.nix
 delete mode 100755 pkgs/tools/misc/viddy/update.sh

diff --git a/pkgs/by-name/vi/viddy/package.nix b/pkgs/by-name/vi/viddy/package.nix
new file mode 100644
index 000000000000..293990d4d545
--- /dev/null
+++ b/pkgs/by-name/vi/viddy/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "viddy";
+  version = "1.1.5";
+
+  src = fetchFromGitHub {
+    owner = "sachaos";
+    repo = "viddy";
+    rev = "v${version}";
+    hash = "sha256-RewzToI7vhaH8r6ZWDLgfSJOOCm26Udkzh9+xkJP2jE=";
+  };
+
+  cargoHash = "sha256-NhgiaUEUTfsbVqFkBgLPc3A8XmtwgQ5tp673zFD4TGI=";
+
+  # requires nightly features
+  env.RUSTC_BOOTSTRAP = 1;
+
+  env.VERGEN_BUILD_DATE = "2024-09-30"; # managed via the update script
+  env.VERGEN_GIT_DESCRIBE = "Nixpkgs";
+
+  passthru.updateScript.command = [ ./update.sh ];
+
+  meta = with lib; {
+    description = "Modern watch command, time machine and pager etc.";
+    changelog = "https://github.com/sachaos/viddy/releases";
+    homepage = "https://github.com/sachaos/viddy";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      j-hui
+      phanirithvij
+    ];
+    mainProgram = "viddy";
+  };
+}
diff --git a/pkgs/by-name/vi/viddy/update.sh b/pkgs/by-name/vi/viddy/update.sh
new file mode 100755
index 000000000000..4740effde4a2
--- /dev/null
+++ b/pkgs/by-name/vi/viddy/update.sh
@@ -0,0 +1,44 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts nix-prefetch
+
+# adapted from pkgs/by-name/ya/yazi-unwrapped/update.sh
+
+set -eou pipefail
+
+NIXPKGS_DIR="$PWD"
+SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+
+# Get latest release
+VIDDY_RELEASE=$(
+    curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+        https://api.github.com/repos/sachaos/viddy/releases/latest
+)
+
+# Get release information
+latestBuildDate=$(echo "$VIDDY_RELEASE" | jq -r ".published_at")
+latestVersion=$(echo "$VIDDY_RELEASE" | jq -r ".tag_name")
+
+latestBuildDate="${latestBuildDate%T*}" # remove the timestamp and get the date
+latestVersion="${latestVersion:1}"      # remove first char 'v'
+
+oldVersion=$(nix eval --raw -f "$NIXPKGS_DIR" viddy.version)
+
+if [[ "$oldVersion" == "$latestVersion" ]]; then
+    echo "viddy is up-to-date: ${oldVersion}"
+    exit 0
+fi
+
+echo "Updating viddy"
+
+# Version
+update-source-version viddy "${latestVersion}"
+
+pushd "$SCRIPT_DIR"
+# Build date
+sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' default.nix
+
+# Hashes
+# https://github.com/msteen/nix-prefetch/issues/51
+cargoHash=$(nix-prefetch --option extra-experimental-features flakes "{ sha256 }: (import $NIXPKGS_DIR {}).viddy.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
+sed -i -E 's#\bcargoHash = ".*?"#cargoHash = "'"$cargoHash"'"#' default.nix
+popd
diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
deleted file mode 100644
index 293990d4d545..000000000000
--- a/pkgs/tools/misc/viddy/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "viddy";
-  version = "1.1.5";
-
-  src = fetchFromGitHub {
-    owner = "sachaos";
-    repo = "viddy";
-    rev = "v${version}";
-    hash = "sha256-RewzToI7vhaH8r6ZWDLgfSJOOCm26Udkzh9+xkJP2jE=";
-  };
-
-  cargoHash = "sha256-NhgiaUEUTfsbVqFkBgLPc3A8XmtwgQ5tp673zFD4TGI=";
-
-  # requires nightly features
-  env.RUSTC_BOOTSTRAP = 1;
-
-  env.VERGEN_BUILD_DATE = "2024-09-30"; # managed via the update script
-  env.VERGEN_GIT_DESCRIBE = "Nixpkgs";
-
-  passthru.updateScript.command = [ ./update.sh ];
-
-  meta = with lib; {
-    description = "Modern watch command, time machine and pager etc.";
-    changelog = "https://github.com/sachaos/viddy/releases";
-    homepage = "https://github.com/sachaos/viddy";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      j-hui
-      phanirithvij
-    ];
-    mainProgram = "viddy";
-  };
-}
diff --git a/pkgs/tools/misc/viddy/update.sh b/pkgs/tools/misc/viddy/update.sh
deleted file mode 100755
index 4740effde4a2..000000000000
--- a/pkgs/tools/misc/viddy/update.sh
+++ /dev/null
@@ -1,44 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts nix-prefetch
-
-# adapted from pkgs/by-name/ya/yazi-unwrapped/update.sh
-
-set -eou pipefail
-
-NIXPKGS_DIR="$PWD"
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-
-# Get latest release
-VIDDY_RELEASE=$(
-    curl --silent ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
-        https://api.github.com/repos/sachaos/viddy/releases/latest
-)
-
-# Get release information
-latestBuildDate=$(echo "$VIDDY_RELEASE" | jq -r ".published_at")
-latestVersion=$(echo "$VIDDY_RELEASE" | jq -r ".tag_name")
-
-latestBuildDate="${latestBuildDate%T*}" # remove the timestamp and get the date
-latestVersion="${latestVersion:1}"      # remove first char 'v'
-
-oldVersion=$(nix eval --raw -f "$NIXPKGS_DIR" viddy.version)
-
-if [[ "$oldVersion" == "$latestVersion" ]]; then
-    echo "viddy is up-to-date: ${oldVersion}"
-    exit 0
-fi
-
-echo "Updating viddy"
-
-# Version
-update-source-version viddy "${latestVersion}"
-
-pushd "$SCRIPT_DIR"
-# Build date
-sed -i 's#env.VERGEN_BUILD_DATE = "[^"]*"#env.VERGEN_BUILD_DATE = "'"${latestBuildDate}"'"#' default.nix
-
-# Hashes
-# https://github.com/msteen/nix-prefetch/issues/51
-cargoHash=$(nix-prefetch --option extra-experimental-features flakes "{ sha256 }: (import $NIXPKGS_DIR {}).viddy.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
-sed -i -E 's#\bcargoHash = ".*?"#cargoHash = "'"$cargoHash"'"#' default.nix
-popd
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 207b82ffe11f..344532d0be0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38405,8 +38405,6 @@ with pkgs;
 
   vhs = callPackage ../applications/misc/vhs { };
 
-  viddy = callPackage ../tools/misc/viddy { };
-
   viennarna = callPackage ../applications/science/molecular-dynamics/viennarna { };
 
   viewnior = callPackage ../applications/graphics/viewnior { };
