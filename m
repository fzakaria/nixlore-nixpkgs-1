From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boundary-bin: renamed from boundary
Date: Tue, 05 Nov 2024 02:34:20 +0000
Message-ID: <353748.patch.1ba9b6305681@nixpkgs.nixlore.dev>
In-Reply-To: <353748@nixpkgs.nixlore.dev>
References: <353748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353748/commits/1ba9b63056818eb855cdae598d0be8b3fecb1eda
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boundary-bin/package.nix | 79 ++++++++++++++++++++++++
 pkgs/by-name/bo/boundary-bin/update.sh   | 38 ++++++++++++
 pkgs/by-name/bo/boundary/package.nix     | 79 ------------------------
 pkgs/by-name/bo/boundary/update.sh       | 38 ------------
 4 files changed, 117 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/bo/boundary-bin/package.nix
 create mode 100644 pkgs/by-name/bo/boundary-bin/update.sh
 delete mode 100644 pkgs/by-name/bo/boundary/package.nix
 delete mode 100644 pkgs/by-name/bo/boundary/update.sh

diff --git a/pkgs/by-name/bo/boundary-bin/package.nix b/pkgs/by-name/bo/boundary-bin/package.nix
new file mode 100644
index 000000000000..5e5acd02a9f8
--- /dev/null
+++ b/pkgs/by-name/bo/boundary-bin/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "boundary-bin";
+  version = "0.18.1";
+
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      suffix = selectSystem {
+        x86_64-linux = "linux_amd64";
+        aarch64-linux = "linux_arm64";
+        x86_64-darwin = "darwin_amd64";
+        aarch64-darwin = "darwin_arm64";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-takZli6Zo06f2a0Qe/TI/KE67tsodmJh9EufhPSWsaQ=";
+        aarch64-linux = "sha256-2ZbQPM6d+y2wxLlJoVflmn4fE1+dCtL/66QJrjmwcD0=";
+        x86_64-darwin = "sha256-GS68+3c4lNtvYj+vR+AHbD/7Dg9+ekyG7DXViCAnvHg=";
+        aarch64-darwin = "sha256-MeV7IK/J50uwKuguygu60zk8o01sMgBm1mk7cXJh+KM=";
+      };
+    in
+    fetchzip {
+      url = "https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${suffix}.zip";
+      inherit hash;
+      stripRoot = false;
+    };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D boundary $out/bin/boundary
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/boundary --help
+    $out/bin/boundary version
+    runHook postInstallCheck
+  '';
+
+  dontPatchELF = true;
+  dontPatchShebangs = true;
+  dontStrip = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://boundaryproject.io/";
+    changelog = "https://github.com/hashicorp/boundary/blob/v${version}/CHANGELOG.md";
+    description = "Enables identity-based access management for dynamic infrastructure";
+    longDescription = ''
+      Boundary provides a secure way to access hosts and critical systems
+      without having to manage credentials or expose your network, and is
+      entirely open source.
+
+      Boundary is designed to be straightforward to understand, highly scalable,
+      and resilient. It can run in clouds, on-prem, secure enclaves and more,
+      and does not require an agent to be installed on every end host.
+    '';
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.bsl11;
+    maintainers = with maintainers; [
+      jk
+      techknowlogick
+    ];
+    platforms = platforms.unix;
+    mainProgram = "boundary";
+  };
+}
diff --git a/pkgs/by-name/bo/boundary-bin/update.sh b/pkgs/by-name/bo/boundary-bin/update.sh
new file mode 100644
index 000000000000..0418b2b3dd0a
--- /dev/null
+++ b/pkgs/by-name/bo/boundary-bin/update.sh
@@ -0,0 +1,38 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gawk nix-prefetch
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
+
+function calc_hash () {
+    local version=$1
+    local arch=$2
+    url="https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${arch}.zip"
+    zip_hash=$(nix-prefetch-url --unpack $url)
+    nix hash to-sri --type sha256 "$zip_hash"
+}
+
+replace_sha() {
+  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
+}
+
+# https://releases.hashicorp.com/boundary/0.1.4/boundary_0.1.4_linux_amd64.zip
+BOUNDARY_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/hashicorp/boundary/releases/latest | awk -F'/' '{print $NF}' | sed 's/v//')
+
+BOUNDARY_LINUX_X64_SHA256=$(calc_hash "$BOUNDARY_VER" "linux_amd64")
+BOUNDARY_DARWIN_X64_SHA256=$(calc_hash "$BOUNDARY_VER" "darwin_amd64")
+BOUNDARY_LINUX_AARCH64_SHA256=$(calc_hash "$BOUNDARY_VER" "linux_arm64")
+BOUNDARY_DARWIN_AARCH64_SHA256=$(calc_hash "$BOUNDARY_VER" "darwin_arm64")
+
+sed -i "s/version = \".*\"/version = \"$BOUNDARY_VER\"/" "$NIX_DRV"
+
+replace_sha "x86_64-linux" "$BOUNDARY_LINUX_X64_SHA256"
+replace_sha "x86_64-darwin" "$BOUNDARY_DARWIN_X64_SHA256"
+replace_sha "aarch64-linux" "$BOUNDARY_LINUX_AARCH64_SHA256"
+replace_sha "aarch64-darwin" "$BOUNDARY_DARWIN_AARCH64_SHA256"
diff --git a/pkgs/by-name/bo/boundary/package.nix b/pkgs/by-name/bo/boundary/package.nix
deleted file mode 100644
index ebc99ceddaeb..000000000000
--- a/pkgs/by-name/bo/boundary/package.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchzip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "boundary";
-  version = "0.18.0";
-
-  src =
-    let
-      inherit (stdenv.hostPlatform) system;
-      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
-      suffix = selectSystem {
-        x86_64-linux = "linux_amd64";
-        aarch64-linux = "linux_arm64";
-        x86_64-darwin = "darwin_amd64";
-        aarch64-darwin = "darwin_arm64";
-      };
-      hash = selectSystem {
-        x86_64-linux = "sha256-Wp1gPFQkOv+ZCEy0D2Tw9l6aCZekdpkXYcTZNheJHEg=";
-        aarch64-linux = "sha256-jBYu4m3L+j/coJ4D9cPA8mSBYiLiUyVKp98x6mdrrrk=";
-        x86_64-darwin = "sha256-OuiF1pgutt69ghlkLkEwkWMIFjvAsY7YUZERHNiToMs=";
-        aarch64-darwin = "sha256-sYKA02euri/K8FM8GoY7Y/WWLE2nBSoiNoxSdUPunWA=";
-      };
-    in
-    fetchzip {
-      url = "https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${suffix}.zip";
-      inherit hash;
-      stripRoot = false;
-    };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D boundary $out/bin/boundary
-    runHook postInstall
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/boundary --help
-    $out/bin/boundary version
-    runHook postInstallCheck
-  '';
-
-  dontPatchELF = true;
-  dontPatchShebangs = true;
-  dontStrip = true;
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    homepage = "https://boundaryproject.io/";
-    changelog = "https://github.com/hashicorp/boundary/blob/v${version}/CHANGELOG.md";
-    description = "Enables identity-based access management for dynamic infrastructure";
-    longDescription = ''
-      Boundary provides a secure way to access hosts and critical systems
-      without having to manage credentials or expose your network, and is
-      entirely open source.
-
-      Boundary is designed to be straightforward to understand, highly scalable,
-      and resilient. It can run in clouds, on-prem, secure enclaves and more,
-      and does not require an agent to be installed on every end host.
-    '';
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.bsl11;
-    maintainers = with maintainers; [
-      jk
-      techknowlogick
-    ];
-    platforms = platforms.unix;
-    mainProgram = "boundary";
-  };
-}
diff --git a/pkgs/by-name/bo/boundary/update.sh b/pkgs/by-name/bo/boundary/update.sh
deleted file mode 100644
index 0418b2b3dd0a..000000000000
--- a/pkgs/by-name/bo/boundary/update.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk nix-prefetch
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-NIX_DRV="$ROOT/package.nix"
-if [ ! -f "$NIX_DRV" ]; then
-  echo "ERROR: cannot find package.nix in $ROOT"
-  exit 1
-fi
-
-function calc_hash () {
-    local version=$1
-    local arch=$2
-    url="https://releases.hashicorp.com/boundary/${version}/boundary_${version}_${arch}.zip"
-    zip_hash=$(nix-prefetch-url --unpack $url)
-    nix hash to-sri --type sha256 "$zip_hash"
-}
-
-replace_sha() {
-  sed -i "s#$1 = \"sha256-.\{44\}\"#$1 = \"$2\"#" "$NIX_DRV"
-}
-
-# https://releases.hashicorp.com/boundary/0.1.4/boundary_0.1.4_linux_amd64.zip
-BOUNDARY_VER=$(curl -Ls -w "%{url_effective}" -o /dev/null https://github.com/hashicorp/boundary/releases/latest | awk -F'/' '{print $NF}' | sed 's/v//')
-
-BOUNDARY_LINUX_X64_SHA256=$(calc_hash "$BOUNDARY_VER" "linux_amd64")
-BOUNDARY_DARWIN_X64_SHA256=$(calc_hash "$BOUNDARY_VER" "darwin_amd64")
-BOUNDARY_LINUX_AARCH64_SHA256=$(calc_hash "$BOUNDARY_VER" "linux_arm64")
-BOUNDARY_DARWIN_AARCH64_SHA256=$(calc_hash "$BOUNDARY_VER" "darwin_arm64")
-
-sed -i "s/version = \".*\"/version = \"$BOUNDARY_VER\"/" "$NIX_DRV"
-
-replace_sha "x86_64-linux" "$BOUNDARY_LINUX_X64_SHA256"
-replace_sha "x86_64-darwin" "$BOUNDARY_DARWIN_X64_SHA256"
-replace_sha "aarch64-linux" "$BOUNDARY_LINUX_AARCH64_SHA256"
-replace_sha "aarch64-darwin" "$BOUNDARY_DARWIN_AARCH64_SHA256"
