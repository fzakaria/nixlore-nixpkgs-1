From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phoenixd: 0.5.0 -> 0.6.0
Date: Wed, 21 May 2025 18:56:56 +0000
Message-ID: <409516.patch.c9b03fc36ccd@nixpkgs.nixlore.dev>
In-Reply-To: <409516@nixpkgs.nixlore.dev>
References: <409516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409516/commits/c9b03fc36ccd4d2c744aa83cf339e57e357af870
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phoenixd/package.nix | 72 ++++++++++++++++------------
 pkgs/by-name/ph/phoenixd/update.sh   | 24 ++++++++++
 2 files changed, 65 insertions(+), 31 deletions(-)
 create mode 100755 pkgs/by-name/ph/phoenixd/update.sh

diff --git a/pkgs/by-name/ph/phoenixd/package.nix b/pkgs/by-name/ph/phoenixd/package.nix
index 0fadbdf22b63..e48baa57c262 100644
--- a/pkgs/by-name/ph/phoenixd/package.nix
+++ b/pkgs/by-name/ph/phoenixd/package.nix
@@ -1,6 +1,6 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchurl,
   unzip,
   autoPatchelfHook,
@@ -9,32 +9,35 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "phoenixd";
-  version = "0.5.0";
-
-  suffix =
-    {
-      aarch64-darwin = "macos-arm64";
-      x86_64-darwin = "macos-x64";
-      x86_64-linux = "linux-x64";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  src = fetchurl {
-    url = "https://github.com/ACINQ/phoenixd/releases/download/v${version}/phoenix-${version}-${suffix}.zip";
-    hash =
-      {
-        aarch64-darwin = "sha256-hfg/gca27t8psG1+7u5DvHCuQDQJou6Fp3+ySaz+MXc=";
-        x86_64-darwin = "sha256-qpwkt2rbilpQVmAkl6Q4XyecSzayzYb1k5H5ur7SItk=";
-        x86_64-linux = "sha256-lshsJQ9km8C+KDtp1nQiK8h7LJN3A8GlGN6Yhb3VPtk=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-  };
+  version = "0.6.0";
 
-  nativeBuildInputs = [ unzip ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
+  src =
+    let
+      selectSystem =
+        attrs:
+        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+      suffix = selectSystem {
+        aarch64-darwin = "macos-arm64";
+        x86_64-darwin = "macos-x64";
+        x86_64-linux = "linux-x64";
+        aarch64-linux = "linux-arm64";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/ACINQ/phoenixd/releases/download/v${finalAttrs.version}/phoenixd-${finalAttrs.version}-${suffix}.zip";
+      hash = selectSystem {
+        aarch64-darwin = "sha256-CJCGVL6az02Yxdj7RpXMScSdx+yKvMfBMKE0SaBYTow=";
+        x86_64-darwin = "sha256-ClSyQ8Ir13wVBBpYivv2W+s5ZlYrx+6drUbUp5EhlBo=";
+        x86_64-linux = "sha256-z+gfiFor8nDHl2vjGCA0RYKrUXmdiRX6ztucXOOxLoI=";
+        aarch64-linux = "sha256-YkGJJS3dSHtxB891urGdL3f5F5TYIKBHKRrREAk5NkM=";
+      };
+    };
 
-  buildInputs = lib.optionals stdenv.isLinux [
+  nativeBuildInputs = [ unzip ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libgcc # provides libgcc_s.so.1
     libxcrypt-legacy # provides libcrypt.so.1
     zlib # provides libz.so.1
@@ -43,17 +46,24 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp phoenix{-cli,d} $out/bin/
+    install -Dm0755 phoenix-cli $out/bin/phoenix-cli
+    install -Dm0755 phoenixd $out/bin/phoenixd
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  passthru.updateScript = ./update.sh;
+
+  meta = {
     description = "Server equivalent of the popular Phoenix wallet for mobile";
     homepage = "https://phoenix.acinq.co/server";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ prusnak ];
-    platforms = platforms.linux ++ platforms.darwin;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ prusnak ];
+    platforms = [
+      "aarch64-linux"
+      "aarch64-darwin"
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
   };
-}
+})
diff --git a/pkgs/by-name/ph/phoenixd/update.sh b/pkgs/by-name/ph/phoenixd/update.sh
new file mode 100755
index 000000000000..3b43d0443740
--- /dev/null
+++ b/pkgs/by-name/ph/phoenixd/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix curl coreutils common-updater-scripts nix-update
+
+set -eou pipefail
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; phoenixd.version or (lib.getVersion phoenixd)" | tr -d '"')
+nix-update phoenixd --system x86_64-linux
+latestVersion=$(nix-instantiate --eval -E "with import ./. {}; phoenixd.version or (lib.getVersion phoenixd)" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+for system in \
+    aarch64-linux \
+    x86_64-darwin \
+    aarch64-darwin; do
+    hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; phoenixd.src.url" --system "$system" | tr -d '"')))
+    update-source-version phoenixd $latestVersion $hash --system=$system --ignore-same-version
+done
