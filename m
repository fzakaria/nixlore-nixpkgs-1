From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pdfium-binaries: init at 6721
Date: Sat, 16 Nov 2024 02:46:56 +0000
Message-ID: <356332.patch.79bd24f57edb@nixpkgs.nixlore.dev>
In-Reply-To: <356332@nixpkgs.nixlore.dev>
References: <356332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356332/commits/79bd24f57edb8c4991eda5b1f00a6190328728b7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b169c7edf40d3dd28869dd642521e8f489e8c69)
---
 pkgs/by-name/pd/pdfium-binaries/package.nix | 59 +++++++++++++++++++++
 pkgs/by-name/pd/pdfium-binaries/update.sh   | 23 ++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfium-binaries/package.nix
 create mode 100755 pkgs/by-name/pd/pdfium-binaries/update.sh

diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
new file mode 100644
index 000000000000..71ccbc8d27a1
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium-binaries/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchzip,
+  stdenv,
+}:
+let
+  version = "6721";
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      selectSystem = attrs: attrs.${system};
+      suffix = selectSystem {
+        x86_64-linux = "linux-x64";
+        aarch64-linux = "linux-arm64";
+        x86_64-darwin = "mac-x64";
+        aarch64-darwin = "mac-arm64";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-SHCYdw3X8Uy9CgT8SN90FKdPKIk6VZFjIb6NYfOgoCo=";
+        aarch64-linux = "sha256-RqyzxQ2RnBuoFBAxJVC8x/XDpJJWdJ45dJXV/Yzh7pM=";
+        x86_64-darwin = "sha256-7XuBlG2pUtSN5kdcTTLbijEHHX5IU5kTj1aW8ZHHS2M=";
+        aarch64-darwin = "sha256-ZNsQkay8ZF2RQ6dKJ24GawIthjFgB5TUa08LNKpZv1A=";
+      };
+    in
+    fetchzip {
+      url = "https://github.com/bblanchon/pdfium-binaries/releases/download/chromium%2F${version}/pdfium-${suffix}.tgz";
+      inherit hash;
+      stripRoot = false;
+    };
+in
+stdenv.mkDerivation {
+  pname = "pdfium-binaries";
+  inherit version src;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r ./ $out/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Binary distribution of PDFium";
+    homepage = "https://github.com/bblanchon/pdfium-binaries";
+    license = with lib.licenses; [ asl20 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = [
+      "aarch64-linux"
+      "aarch64-darwin"
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+  };
+}
diff --git a/pkgs/by-name/pd/pdfium-binaries/update.sh b/pkgs/by-name/pd/pdfium-binaries/update.sh
new file mode 100755
index 000000000000..c32ef7fab65d
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium-binaries/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
+
+latestVersion=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/bblanchon/pdfium-binaries/releases/latest | jq -r '.tag_name | ltrimstr("chromium/")')
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; pdfium-binaries.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+for i in \
+    "x86_64-linux linux-x64" \
+    "aarch64-linux linux-arm64" \
+    "x86_64-darwin mac-x64" \
+    "aarch64-darwin mac-arm64"; do
+    set -- $i
+    prefetch=$(nix-prefetch-url --unpack "https://github.com/bblanchon/pdfium-binaries/releases/download/chromium%2F$latestVersion/pdfium-$2.tgz")
+    hash=$(nix hash convert --hash-algo sha256 --to sri $prefetch)
+    update-source-version pdfium-binaries $latestVersion $hash --system=$1 --ignore-same-version
+done
