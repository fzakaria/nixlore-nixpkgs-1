From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] zrok: move to by-name
Date: Tue, 28 Jan 2025 12:11:46 +0000
Message-ID: <377542.patch.4f78d44f9b73@nixpkgs.nixlore.dev>
In-Reply-To: <377542@nixpkgs.nixlore.dev>
References: <377542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377542/commits/4f78d44f9b7370b37c5427ff635b203915e3eeec
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zrok/package.nix       | 67 ++++++++++++++++++++++++++
 pkgs/by-name/zr/zrok/update.sh         | 38 +++++++++++++++
 pkgs/tools/networking/zrok/default.nix | 67 --------------------------
 pkgs/tools/networking/zrok/update.sh   | 38 ---------------
 pkgs/top-level/all-packages.nix        |  2 -
 5 files changed, 105 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/zr/zrok/package.nix
 create mode 100755 pkgs/by-name/zr/zrok/update.sh
 delete mode 100644 pkgs/tools/networking/zrok/default.nix
 delete mode 100755 pkgs/tools/networking/zrok/update.sh

diff --git a/pkgs/by-name/zr/zrok/package.nix b/pkgs/by-name/zr/zrok/package.nix
new file mode 100644
index 000000000000..93ead3af039c
--- /dev/null
+++ b/pkgs/by-name/zr/zrok/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+
+  plat =
+    {
+      x86_64-linux = "linux_amd64";
+      aarch64-linux = "linux_arm64";
+      armv7l-linux = "linux_armv7";
+    }
+    .${system} or throwSystem;
+
+  hash =
+    {
+      x86_64-linux = "sha256-eF+PazWfQjWvrQrrf1D/8wEJgzQZGzpWEEYsJTN07pM=";
+      aarch64-linux = "sha256-y8Vqh4I8BW2KfK6TVbRAT1Hx0G0oAJrkCDihgO8VH18=";
+      armv7l-linux = "sha256-RSwBFM6glrVbl7KttGT7kl/sB8ctyVhu+MZUXSmFyYY=";
+    }
+    .${system} or throwSystem;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zrok";
+  version = "0.4.45";
+
+  src = fetchzip {
+    url = "https://github.com/openziti/zrok/releases/download/v${finalAttrs.version}/zrok_${finalAttrs.version}_${plat}.tar.gz";
+    stripRoot = false;
+    inherit hash;
+  };
+
+  updateScript = ./update.sh;
+
+  installPhase =
+    let
+      interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      cp zrok $out/bin/
+      chmod +x $out/bin/zrok
+      patchelf --set-interpreter "${interpreter}" "$out/bin/zrok"
+
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Geo-scale, next-generation sharing platform built on top of OpenZiti";
+    homepage = "https://zrok.io";
+    license = lib.licenses.asl20;
+    mainProgram = "zrok";
+    maintainers = [ lib.maintainers.bandresen ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "armv7l-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/zr/zrok/update.sh b/pkgs/by-name/zr/zrok/update.sh
new file mode 100755
index 000000000000..71a09919a850
--- /dev/null
+++ b/pkgs/by-name/zr/zrok/update.sh
@@ -0,0 +1,38 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gawk nix-prefetch
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/default.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find default.nix in $ROOT"
+  exit 1
+fi
+
+fetch_arch() {
+  VER="$1"; ARCH="$2"
+  URL="https://github.com/openziti/zrok/releases/download/v${VER}/zrok_${VER}_${ARCH}.tar.gz"
+  nix-prefetch "{ stdenv, fetchzip }:
+stdenv.mkDerivation rec {
+  pname = \"zrok\"; version = \"${VER}\";
+  src = fetchzip { url = \"$URL\"; stripRoot = false; };
+}
+"
+}
+
+replace_sha() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+ZROK_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/openziti/zrok/releases/latest | awk -F'/' '{print $NF}' | sed 's/v//')
+
+ZROK_LINUX_X64_SHA256=$(fetch_arch "$ZROK_VER" "linux_amd64")
+ZROK_LINUX_AARCH64_SHA256=$(fetch_arch "$ZROK_VER" "linux_arm64")
+ZROK_LINUX_ARMV7L_SHA256=$(fetch_arch "$ZROK_VER" "linux_armv7")
+
+sed -i "s/version = \".*\"/version = \"$ZROK_VER\"/" "$NIX_DRV"
+
+replace_sha "x86_64-linux" "$ZROK_LINUX_X64_SHA256"
+replace_sha "aarch64-linux" "$ZROK_LINUX_AARCH64_SHA256"
+replace_sha "armv7l-linux" "$ZROK_LINUX_ARMV7L_SHA256"
diff --git a/pkgs/tools/networking/zrok/default.nix b/pkgs/tools/networking/zrok/default.nix
deleted file mode 100644
index 93ead3af039c..000000000000
--- a/pkgs/tools/networking/zrok/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-}:
-
-let
-  inherit (stdenv.hostPlatform) system;
-  throwSystem = throw "Unsupported system: ${system}";
-
-  plat =
-    {
-      x86_64-linux = "linux_amd64";
-      aarch64-linux = "linux_arm64";
-      armv7l-linux = "linux_armv7";
-    }
-    .${system} or throwSystem;
-
-  hash =
-    {
-      x86_64-linux = "sha256-eF+PazWfQjWvrQrrf1D/8wEJgzQZGzpWEEYsJTN07pM=";
-      aarch64-linux = "sha256-y8Vqh4I8BW2KfK6TVbRAT1Hx0G0oAJrkCDihgO8VH18=";
-      armv7l-linux = "sha256-RSwBFM6glrVbl7KttGT7kl/sB8ctyVhu+MZUXSmFyYY=";
-    }
-    .${system} or throwSystem;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zrok";
-  version = "0.4.45";
-
-  src = fetchzip {
-    url = "https://github.com/openziti/zrok/releases/download/v${finalAttrs.version}/zrok_${finalAttrs.version}_${plat}.tar.gz";
-    stripRoot = false;
-    inherit hash;
-  };
-
-  updateScript = ./update.sh;
-
-  installPhase =
-    let
-      interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp zrok $out/bin/
-      chmod +x $out/bin/zrok
-      patchelf --set-interpreter "${interpreter}" "$out/bin/zrok"
-
-      runHook postInstall
-    '';
-
-  meta = {
-    description = "Geo-scale, next-generation sharing platform built on top of OpenZiti";
-    homepage = "https://zrok.io";
-    license = lib.licenses.asl20;
-    mainProgram = "zrok";
-    maintainers = [ lib.maintainers.bandresen ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "armv7l-linux"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/tools/networking/zrok/update.sh b/pkgs/tools/networking/zrok/update.sh
deleted file mode 100755
index 71a09919a850..000000000000
--- a/pkgs/tools/networking/zrok/update.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk nix-prefetch
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/default.nix"
-if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find default.nix in $ROOT"
-  exit 1
-fi
-
-fetch_arch() {
-  VER="$1"; ARCH="$2"
-  URL="https://github.com/openziti/zrok/releases/download/v${VER}/zrok_${VER}_${ARCH}.tar.gz"
-  nix-prefetch "{ stdenv, fetchzip }:
-stdenv.mkDerivation rec {
-  pname = \"zrok\"; version = \"${VER}\";
-  src = fetchzip { url = \"$URL\"; stripRoot = false; };
-}
-"
-}
-
-replace_sha() {
-  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
-}
-
-ZROK_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/openziti/zrok/releases/latest | awk -F'/' '{print $NF}' | sed 's/v//')
-
-ZROK_LINUX_X64_SHA256=$(fetch_arch "$ZROK_VER" "linux_amd64")
-ZROK_LINUX_AARCH64_SHA256=$(fetch_arch "$ZROK_VER" "linux_arm64")
-ZROK_LINUX_ARMV7L_SHA256=$(fetch_arch "$ZROK_VER" "linux_armv7")
-
-sed -i "s/version = \".*\"/version = \"$ZROK_VER\"/" "$NIX_DRV"
-
-replace_sha "x86_64-linux" "$ZROK_LINUX_X64_SHA256"
-replace_sha "aarch64-linux" "$ZROK_LINUX_AARCH64_SHA256"
-replace_sha "armv7l-linux" "$ZROK_LINUX_ARMV7L_SHA256"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fc4e9e35310..9b937bd1207a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18125,8 +18125,6 @@ with pkgs;
     callPackage ../applications/networking/znc/modules.nix { }
   );
 
-  zrok = callPackage ../tools/networking/zrok { };
-
   bullet = callPackage ../development/libraries/bullet {
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
   };
