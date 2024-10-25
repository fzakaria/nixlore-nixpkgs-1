From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _1password-cli: rename from _1password
Date: Fri, 25 Oct 2024 22:11:36 +0000
Message-ID: <351281.patch.6cb661ed93f8@nixpkgs.nixlore.dev>
In-Reply-To: <351281@nixpkgs.nixlore.dev>
References: <351281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351281/commits/6cb661ed93f8ed278bacf88b983cb53acf448ee8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses the 1password-cli in reference to the application, while
the actual desktop application is just 1password.
---
 pkgs/by-name/_1/_1password-cli/package.nix | 100 +++++++++++++++++++++
 pkgs/by-name/_1/_1password-cli/update.sh   |  42 +++++++++
 pkgs/by-name/_1/_1password/package.nix     | 100 ---------------------
 pkgs/by-name/_1/_1password/update.sh       |  42 ---------
 pkgs/top-level/aliases.nix                 |   3 +
 5 files changed, 145 insertions(+), 142 deletions(-)
 create mode 100644 pkgs/by-name/_1/_1password-cli/package.nix
 create mode 100755 pkgs/by-name/_1/_1password-cli/update.sh
 delete mode 100644 pkgs/by-name/_1/_1password/package.nix
 delete mode 100755 pkgs/by-name/_1/_1password/update.sh

diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
new file mode 100644
index 000000000000..085013667620
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchzip,
+  autoPatchelfHook,
+  installShellFiles,
+  cpio,
+  xar,
+  versionCheckHook,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  fetch =
+    srcPlatform: hash: extension:
+    let
+      args = {
+        url = "https://cache.agilebits.com/dist/1P/op2/pkg/v${version}/op_${srcPlatform}_v${version}.${extension}";
+        inherit hash;
+      } // lib.optionalAttrs (extension == "zip") { stripRoot = false; };
+    in
+    if extension == "zip" then fetchzip args else fetchurl args;
+
+  pname = "1password-cli";
+  version = "2.30.0";
+  sources = rec {
+    aarch64-linux = fetch "linux_arm64" "sha256-KNduqspTzLEHmymSefLnnhIBcIQWx2tshvOc0NwDek0=" "zip";
+    i686-linux = fetch "linux_386" "sha256-StdWtD3tz6bKqSem/GFqeRHzkbv4aP7d7dKKtgNhuY8=" "zip";
+    x86_64-linux = fetch "linux_amd64" "sha256-bzhRkpR3te1bcBEfP2BR6SECTC9sRFDshl7B+/278Kg=" "zip";
+    aarch64-darwin =
+      fetch "apple_universal" "sha256-L1SZWQWjAJDZydlAttbWLS7igZNAvOmIyaUUdVbvEa8="
+        "pkg";
+    x86_64-darwin = aarch64-darwin;
+  };
+  platforms = builtins.attrNames sources;
+  mainProgram = "op";
+in
+
+stdenv.mkDerivation {
+  inherit pname version;
+  src =
+    if (builtins.elem system platforms) then
+      sources.${system}
+    else
+      throw "Source for ${pname} is not available for ${system}";
+
+  nativeBuildInputs = [
+    installShellFiles
+    versionCheckHook
+  ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    xar
+    cpio
+  ];
+
+  unpackPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    xar -xf $src
+    zcat op.pkg/Payload | cpio -i
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -D ${mainProgram} $out/bin/${mainProgram}
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    HOME=$TMPDIR
+    installShellCompletion --cmd ${mainProgram} \
+      --bash <($out/bin/${mainProgram} completion bash) \
+      --fish <($out/bin/${mainProgram} completion fish) \
+      --zsh <($out/bin/${mainProgram} completion zsh)
+  '';
+
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  doInstallCheck = true;
+
+  versionCheckProgram = "${builtins.placeholder "out"}/bin/${mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    description = "1Password command-line tool";
+    homepage = "https://developer.1password.com/docs/cli/";
+    downloadPage = "https://app-updates.agilebits.com/product_history/CLI2";
+    maintainers = with maintainers; [
+      joelburget
+      khaneliman
+    ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    inherit mainProgram platforms;
+  };
+}
diff --git a/pkgs/by-name/_1/_1password-cli/update.sh b/pkgs/by-name/_1/_1password-cli/update.sh
new file mode 100755
index 000000000000..4f04279fcea6
--- /dev/null
+++ b/pkgs/by-name/_1/_1password-cli/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused nurl xq-xml
+
+set -eu
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find default.nix in $ROOT"
+  exit 1
+fi
+
+fetch_linux() {
+  VER="$1"
+  ARCH="$2"
+  URL="https://cache.agilebits.com/dist/1P/op2/pkg/v${VER}/op_${ARCH}_v${VER}.zip"
+  nurl --hash --expr "(import <nixpkgs> { }).fetchzip { url = \"$URL\"; stripRoot = false; }"
+}
+
+fetch_darwin() {
+  VER="$1"
+  URL="https://cache.agilebits.com/dist/1P/op2/pkg/v${VER}/op_apple_universal_v${VER}.pkg"
+  nurl --hash --expr "(import <nixpkgs> { }).fetchurl { url = \"$URL\"; }"
+}
+
+replace_sha() {
+  sed -i "s|\"$1\" \"sha256-.\{44\}\"|\"$1\" \"$2\"|" "$NIX_DRV"
+}
+
+CLI_VERSION="$(curl -Ls https://app-updates.agilebits.com/product_history/CLI2 | xq -q 'h3' | head -n1)"
+
+CLI_LINUX_AARCH64_SHA256=$(fetch_linux "$CLI_VERSION" "linux_arm64")
+CLI_LINUX_I686_SHA256=$(fetch_linux "$CLI_VERSION" "linux_386")
+CLI_LINUX_X64_SHA256=$(fetch_linux "$CLI_VERSION" "linux_amd64")
+CLI_DARWIN_UNIVERSAL_SHA256=$(fetch_darwin "$CLI_VERSION")
+
+sed -i "s/version = \".*\"/version = \"$CLI_VERSION\"/" "$NIX_DRV"
+
+replace_sha "linux_arm64" "$CLI_LINUX_AARCH64_SHA256"
+replace_sha "linux_386" "$CLI_LINUX_I686_SHA256"
+replace_sha "linux_amd64" "$CLI_LINUX_X64_SHA256"
+replace_sha "apple_universal" "$CLI_DARWIN_UNIVERSAL_SHA256"
diff --git a/pkgs/by-name/_1/_1password/package.nix b/pkgs/by-name/_1/_1password/package.nix
deleted file mode 100644
index 085013667620..000000000000
--- a/pkgs/by-name/_1/_1password/package.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchzip,
-  autoPatchelfHook,
-  installShellFiles,
-  cpio,
-  xar,
-  versionCheckHook,
-}:
-
-let
-  inherit (stdenv.hostPlatform) system;
-  fetch =
-    srcPlatform: hash: extension:
-    let
-      args = {
-        url = "https://cache.agilebits.com/dist/1P/op2/pkg/v${version}/op_${srcPlatform}_v${version}.${extension}";
-        inherit hash;
-      } // lib.optionalAttrs (extension == "zip") { stripRoot = false; };
-    in
-    if extension == "zip" then fetchzip args else fetchurl args;
-
-  pname = "1password-cli";
-  version = "2.30.0";
-  sources = rec {
-    aarch64-linux = fetch "linux_arm64" "sha256-KNduqspTzLEHmymSefLnnhIBcIQWx2tshvOc0NwDek0=" "zip";
-    i686-linux = fetch "linux_386" "sha256-StdWtD3tz6bKqSem/GFqeRHzkbv4aP7d7dKKtgNhuY8=" "zip";
-    x86_64-linux = fetch "linux_amd64" "sha256-bzhRkpR3te1bcBEfP2BR6SECTC9sRFDshl7B+/278Kg=" "zip";
-    aarch64-darwin =
-      fetch "apple_universal" "sha256-L1SZWQWjAJDZydlAttbWLS7igZNAvOmIyaUUdVbvEa8="
-        "pkg";
-    x86_64-darwin = aarch64-darwin;
-  };
-  platforms = builtins.attrNames sources;
-  mainProgram = "op";
-in
-
-stdenv.mkDerivation {
-  inherit pname version;
-  src =
-    if (builtins.elem system platforms) then
-      sources.${system}
-    else
-      throw "Source for ${pname} is not available for ${system}";
-
-  nativeBuildInputs = [
-    installShellFiles
-    versionCheckHook
-  ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    xar
-    cpio
-  ];
-
-  unpackPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    xar -xf $src
-    zcat op.pkg/Payload | cpio -i
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D ${mainProgram} $out/bin/${mainProgram}
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    HOME=$TMPDIR
-    installShellCompletion --cmd ${mainProgram} \
-      --bash <($out/bin/${mainProgram} completion bash) \
-      --fish <($out/bin/${mainProgram} completion fish) \
-      --zsh <($out/bin/${mainProgram} completion zsh)
-  '';
-
-  dontStrip = stdenv.hostPlatform.isDarwin;
-
-  doInstallCheck = true;
-
-  versionCheckProgram = "${builtins.placeholder "out"}/bin/${mainProgram}";
-  versionCheckProgramArg = [ "--version" ];
-
-  passthru = {
-    updateScript = ./update.sh;
-  };
-
-  meta = with lib; {
-    description = "1Password command-line tool";
-    homepage = "https://developer.1password.com/docs/cli/";
-    downloadPage = "https://app-updates.agilebits.com/product_history/CLI2";
-    maintainers = with maintainers; [
-      joelburget
-      khaneliman
-    ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    inherit mainProgram platforms;
-  };
-}
diff --git a/pkgs/by-name/_1/_1password/update.sh b/pkgs/by-name/_1/_1password/update.sh
deleted file mode 100755
index 4f04279fcea6..000000000000
--- a/pkgs/by-name/_1/_1password/update.sh
+++ /dev/null
@@ -1,42 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nurl xq-xml
-
-set -eu
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/package.nix"
-if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find default.nix in $ROOT"
-  exit 1
-fi
-
-fetch_linux() {
-  VER="$1"
-  ARCH="$2"
-  URL="https://cache.agilebits.com/dist/1P/op2/pkg/v${VER}/op_${ARCH}_v${VER}.zip"
-  nurl --hash --expr "(import <nixpkgs> { }).fetchzip { url = \"$URL\"; stripRoot = false; }"
-}
-
-fetch_darwin() {
-  VER="$1"
-  URL="https://cache.agilebits.com/dist/1P/op2/pkg/v${VER}/op_apple_universal_v${VER}.pkg"
-  nurl --hash --expr "(import <nixpkgs> { }).fetchurl { url = \"$URL\"; }"
-}
-
-replace_sha() {
-  sed -i "s|\"$1\" \"sha256-.\{44\}\"|\"$1\" \"$2\"|" "$NIX_DRV"
-}
-
-CLI_VERSION="$(curl -Ls https://app-updates.agilebits.com/product_history/CLI2 | xq -q 'h3' | head -n1)"
-
-CLI_LINUX_AARCH64_SHA256=$(fetch_linux "$CLI_VERSION" "linux_arm64")
-CLI_LINUX_I686_SHA256=$(fetch_linux "$CLI_VERSION" "linux_386")
-CLI_LINUX_X64_SHA256=$(fetch_linux "$CLI_VERSION" "linux_amd64")
-CLI_DARWIN_UNIVERSAL_SHA256=$(fetch_darwin "$CLI_VERSION")
-
-sed -i "s/version = \".*\"/version = \"$CLI_VERSION\"/" "$NIX_DRV"
-
-replace_sha "linux_arm64" "$CLI_LINUX_AARCH64_SHA256"
-replace_sha "linux_386" "$CLI_LINUX_I686_SHA256"
-replace_sha "linux_amd64" "$CLI_LINUX_X64_SHA256"
-replace_sha "apple_universal" "$CLI_DARWIN_UNIVERSAL_SHA256"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b5959ee8630f..beeb8fac5f1e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -60,6 +60,9 @@ mapAliases {
   forceSystem = system: _:
     (import self.path { localSystem = { inherit system; }; });
 
+  ### _ ###
+  _1password = lib.warn "_1password has been renamed to _1password-cli to better follow upstream name usage" _1password-cli; # Added 2024-10-24
+
   ### A ###
 
   AusweisApp2 = ausweisapp; # Added 2023-11-08
