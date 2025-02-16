From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tailwindcss: make v4 default, move tailwindcss_3 to by-name
Date: Sun, 16 Feb 2025 23:04:56 +0000
Message-ID: <382685.patch.c585679a42a8@nixpkgs.nixlore.dev>
In-Reply-To: <382685@nixpkgs.nixlore.dev>
References: <382685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382685/commits/c585679a42a8376d6ad3d6869f2c1eba36ff0c90
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss/package.nix       |  1 +
 pkgs/by-name/ta/tailwindcss_3/package.nix     | 67 ++++++++++++++++++
 pkgs/by-name/ta/tailwindcss_3/update.sh       | 31 +++++++++
 pkgs/by-name/ta/tailwindcss_4/package.nix     |  1 -
 .../development/tools/tailwindcss/default.nix | 68 -------------------
 pkgs/development/tools/tailwindcss/update.sh  | 31 ---------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 99 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/ta/tailwindcss/package.nix
 create mode 100644 pkgs/by-name/ta/tailwindcss_3/package.nix
 create mode 100755 pkgs/by-name/ta/tailwindcss_3/update.sh
 delete mode 100644 pkgs/development/tools/tailwindcss/default.nix
 delete mode 100755 pkgs/development/tools/tailwindcss/update.sh

diff --git a/pkgs/by-name/ta/tailwindcss/package.nix b/pkgs/by-name/ta/tailwindcss/package.nix
new file mode 100644
index 000000000000..e981f68a88e5
--- /dev/null
+++ b/pkgs/by-name/ta/tailwindcss/package.nix
@@ -0,0 +1 @@
+{ tailwindcss_4 }: tailwindcss_4
diff --git a/pkgs/by-name/ta/tailwindcss_3/package.nix b/pkgs/by-name/ta/tailwindcss_3/package.nix
new file mode 100644
index 000000000000..2f43e836ff9a
--- /dev/null
+++ b/pkgs/by-name/ta/tailwindcss_3/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  runCommand,
+}:
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
+
+  plat =
+    {
+      aarch64-darwin = "macos-arm64";
+      aarch64-linux = "linux-arm64";
+      armv7l-linux = "linux-armv7";
+      x86_64-darwin = "macos-x64";
+      x86_64-linux = "linux-x64";
+    }
+    .${system} or throwSystem;
+
+  hash =
+    {
+      aarch64-darwin = "sha256-odDHmFdZrMygvxLlGsHcvw9s8v/7Yubg9i0JHEd6EKM=";
+      aarch64-linux = "sha256-abE3i4EzGS19L+sSoRb6EtA1WU9Y2z7/IVh55K2M85s=";
+      armv7l-linux = "sha256-cE59ka+6bh9jCImv0NfbNrRjTmKFEswUHVBKW+riiGA=";
+      x86_64-darwin = "sha256-bL2tdL53bAh/+l6aBXUSxUiY+f6IKNM2IhLf4y/JM6M=";
+      x86_64-linux = "sha256-fST3+hkdIZO3jNX1pCpgk+FECVIZCFKfQtgLEf3h8dQ=";
+    }
+    .${system} or throwSystem;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tailwindcss_3";
+  version = "3.4.17";
+
+  src = fetchurl {
+    url = "https://github.com/tailwindlabs/tailwindcss/releases/download/v${finalAttrs.version}/tailwindcss-${plat}";
+    inherit hash;
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp ${finalAttrs.src} $out/bin/tailwindcss
+    chmod 755 $out/bin/tailwindcss
+    runHook postInstall
+  '';
+
+  passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
+    ${lib.getExe finalAttrs.finalPackage} --help > $out
+  '';
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Command-line tool for the CSS framework with composable CSS classes, standalone CLI";
+    homepage = "https://tailwindcss.com/blog/standalone-cli";
+    license = licenses.mit;
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    maintainers = [ maintainers.adamcstephens ];
+    mainProgram = "tailwindcss";
+    platforms = platforms.darwin ++ platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ta/tailwindcss_3/update.sh b/pkgs/by-name/ta/tailwindcss_3/update.sh
new file mode 100755
index 000000000000..b3a9ccf37819
--- /dev/null
+++ b/pkgs/by-name/ta/tailwindcss_3/update.sh
@@ -0,0 +1,31 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq nix-prefetch
+set -eou pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+
+CURRENT_VERSION=$(nix-instantiate --eval --strict --json -A tailwindcss.version . | jq -r .)
+LATEST_VERSION=$(curl --fail --silent https://api.github.com/repos/tailwindlabs/tailwindcss/releases/latest | jq --raw-output .tag_name | sed 's/v//')
+sed -i "s/version = \".*\"/version = \"${LATEST_VERSION}\"/" "$ROOT/default.nix"
+
+if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ]; then
+    echo "tailwindcss already at latest version $CURRENT_VERSION, exiting"
+    exit 0
+fi
+
+function updatePlatform() {
+    NIXPLAT=$1
+    TAILWINDPLAT=$2
+    echo "Updating tailwindcss for $NIXPLAT"
+
+    URL="https://github.com/tailwindlabs/tailwindcss/releases/download/v${LATEST_VERSION}/tailwindcss-${TAILWINDPLAT}"
+    HASH=$(nix hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")")
+
+    sed -i "s,$NIXPLAT = \"sha256.*\",$NIXPLAT = \"${HASH}\"," "$ROOT/default.nix"
+}
+
+updatePlatform aarch64-darwin macos-arm64
+updatePlatform aarch64-linux linux-arm64
+updatePlatform armv7l-linux linux-armv7
+updatePlatform x86_64-darwin macos-x64
+updatePlatform x86_64-linux linux-x64
diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index 9c4128a4df5a..0032ca379844 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -5,7 +5,6 @@
   versionCheckHook,
   autoPatchelfHook,
   makeWrapper,
-  tailwindcss_4,
 }:
 let
   version = "4.0.6";
diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
deleted file mode 100644
index f562cabd500f..000000000000
--- a/pkgs/development/tools/tailwindcss/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  fetchurl,
-  stdenv,
-  runCommand,
-  tailwindcss,
-}:
-let
-  inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
-
-  plat =
-    {
-      aarch64-darwin = "macos-arm64";
-      aarch64-linux = "linux-arm64";
-      armv7l-linux = "linux-armv7";
-      x86_64-darwin = "macos-x64";
-      x86_64-linux = "linux-x64";
-    }
-    .${system} or throwSystem;
-
-  hash =
-    {
-      aarch64-darwin = "sha256-odDHmFdZrMygvxLlGsHcvw9s8v/7Yubg9i0JHEd6EKM=";
-      aarch64-linux = "sha256-abE3i4EzGS19L+sSoRb6EtA1WU9Y2z7/IVh55K2M85s=";
-      armv7l-linux = "sha256-cE59ka+6bh9jCImv0NfbNrRjTmKFEswUHVBKW+riiGA=";
-      x86_64-darwin = "sha256-bL2tdL53bAh/+l6aBXUSxUiY+f6IKNM2IhLf4y/JM6M=";
-      x86_64-linux = "sha256-fST3+hkdIZO3jNX1pCpgk+FECVIZCFKfQtgLEf3h8dQ=";
-    }
-    .${system} or throwSystem;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tailwindcss";
-  version = "3.4.17";
-
-  src = fetchurl {
-    url = "https://github.com/tailwindlabs/tailwindcss/releases/download/v${finalAttrs.version}/tailwindcss-${plat}";
-    inherit hash;
-  };
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp ${finalAttrs.src} $out/bin/tailwindcss
-    chmod 755 $out/bin/tailwindcss
-    runHook postInstall
-  '';
-
-  passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
-    ${lib.getExe finalAttrs.finalPackage} --help > $out
-  '';
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    description = "Command-line tool for the CSS framework with composable CSS classes, standalone CLI";
-    homepage = "https://tailwindcss.com/blog/standalone-cli";
-    license = licenses.mit;
-    sourceProvenance = [ sourceTypes.binaryNativeCode ];
-    maintainers = [ maintainers.adamcstephens ];
-    mainProgram = "tailwindcss";
-    platforms = platforms.darwin ++ platforms.linux;
-  };
-})
diff --git a/pkgs/development/tools/tailwindcss/update.sh b/pkgs/development/tools/tailwindcss/update.sh
deleted file mode 100755
index b3a9ccf37819..000000000000
--- a/pkgs/development/tools/tailwindcss/update.sh
+++ /dev/null
@@ -1,31 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq nix-prefetch
-set -eou pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-
-CURRENT_VERSION=$(nix-instantiate --eval --strict --json -A tailwindcss.version . | jq -r .)
-LATEST_VERSION=$(curl --fail --silent https://api.github.com/repos/tailwindlabs/tailwindcss/releases/latest | jq --raw-output .tag_name | sed 's/v//')
-sed -i "s/version = \".*\"/version = \"${LATEST_VERSION}\"/" "$ROOT/default.nix"
-
-if [ "$CURRENT_VERSION" = "$LATEST_VERSION" ]; then
-    echo "tailwindcss already at latest version $CURRENT_VERSION, exiting"
-    exit 0
-fi
-
-function updatePlatform() {
-    NIXPLAT=$1
-    TAILWINDPLAT=$2
-    echo "Updating tailwindcss for $NIXPLAT"
-
-    URL="https://github.com/tailwindlabs/tailwindcss/releases/download/v${LATEST_VERSION}/tailwindcss-${TAILWINDPLAT}"
-    HASH=$(nix hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")")
-
-    sed -i "s,$NIXPLAT = \"sha256.*\",$NIXPLAT = \"${HASH}\"," "$ROOT/default.nix"
-}
-
-updatePlatform aarch64-darwin macos-arm64
-updatePlatform aarch64-linux linux-arm64
-updatePlatform armv7l-linux linux-armv7
-updatePlatform x86_64-darwin macos-x64
-updatePlatform x86_64-linux linux-x64
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5d9e8ce8a00..9ee8e802c788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1081,8 +1081,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  tailwindcss = callPackage ../development/tools/tailwindcss { };
-
   ufolint = with python3Packages; toPythonApplication ufolint;
 
   valeronoi = qt6Packages.callPackage ../tools/misc/valeronoi { };
