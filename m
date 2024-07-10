From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocis-bin: 5.0.5 -> 6.0.0
Date: Wed, 10 Jul 2024 10:05:18 +0000
Message-ID: <326082.patch.72d34ee020fd@nixpkgs.nixlore.dev>
In-Reply-To: <326082@nixpkgs.nixlore.dev>
References: <326082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326082/commits/72d34ee020fd4460dc3fd9e62577a386583f5f7e
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/owncloud/ocis/releases/tag/v6.0.0

This commit:

* Bumps ocis-bin to 6.0.0
* Adds an update script that can be used by the passthru updateScript [0]
* Adds the full range of architectures released by owncloud
    * darwin: amd64, aarch64
    * linux: i686, x86_64, arm, aarch64

[0]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
---
 pkgs/by-name/oc/ocis-bin/package.nix | 61 ++++++++++++++++++++--------
 pkgs/by-name/oc/ocis-bin/update.sh   | 33 +++++++++++++++
 2 files changed, 77 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/oc/ocis-bin/update.sh

diff --git a/pkgs/by-name/oc/ocis-bin/package.nix b/pkgs/by-name/oc/ocis-bin/package.nix
index f64625b7a5ee..27bc2f3eed54 100644
--- a/pkgs/by-name/oc/ocis-bin/package.nix
+++ b/pkgs/by-name/oc/ocis-bin/package.nix
@@ -5,28 +5,46 @@
   autoPatchelfHook,
 }:
 
+let
+  arch =
+    {
+      i686-linux = "386";
+      x86_64-linux = "amd64";
+      aarch64-linux = "arm64";
+      armv7l-linux = "arm";
+      x86_64-darwin = "amd64";
+      aarch64-darwin = "arm64";
+    }
+    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  os =
+    if stdenv.isLinux then
+      "linux"
+    else if stdenv.isDarwin then
+      "darwin"
+    else
+      throw "Unsupported OS";
+
+  hash =
+    {
+      hash_386-linux = "sha256-wP5ObJVhHnifPhHVWvuKZ1W1sSlEjca/MSydYjb9CTo=";
+      hash_amd64-linux = "sha256-gF5RIEbWrD912kSAXiVgovZN3bGOvQDZDYkar2azpBQ=";
+      hash_arm64-linux = "sha256-51MnjUea64rxgnj6P1Pl3m/VQwnDB6//uPTz8VYI93g=";
+      hash_arm-linux = "sha256-5VqgcGBn9yVqfD14KPtpwBeNexHrulHAROFj5fkt57k=";
+      hash_amd64-darwin = "sha256-8NizERBNlGH13pgtaSOIwYg49VSf9K9DOzngR8ng7N8=";
+      hash_arm64-darwin = "sha256-qcXpUudyTMOExkqIJub6qvC4gpiawg8kOJ68qp+xm9g=";
+    }
+    ."hash_${arch}-${os}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocis-bin";
-  version = "5.0.5";
-  system =
-    if stdenv.isLinux && stdenv.isx86_64 then
-      "linux-amd64"
-    else if stdenv.isLinux && stdenv.isAarch64 then
-      "linux-arm64"
-    else
-      "";
+  version = "6.0.0";
 
   src = fetchurl {
-    url = "https://github.com/owncloud/ocis/releases/download/v${finalAttrs.version}/ocis-${finalAttrs.version}-${finalAttrs.system}";
-
-    hash =
-      if stdenv.isLinux && stdenv.isAarch64 then
-        "sha256-OdtT9NOhh0Fkk+8CDic0NWWbGflk3FcuKB60OycJU5E="
-      else if stdenv.isLinux && stdenv.isx86_64 then
-        "sha256-YAIhtHv/cO4yFpkWoRNMf6t4+ifMtGPTcYu84ZMvfD4="
-      else
-        builtins.throw "Unsupported platform, please contact Nixpkgs maintainers for ocis package";
+    url = "https://github.com/owncloud/ocis/releases/download/v${finalAttrs.version}/ocis-${finalAttrs.version}-${os}-${arch}";
+    inherit hash;
   };
+
   dontUnpack = true;
 
   nativeBuildInputs = [ autoPatchelfHook ];
@@ -37,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "ownCloud Infinite Scale Stack ";
     homepage = "https://owncloud.dev/ocis/";
@@ -50,6 +70,13 @@ stdenv.mkDerivation (finalAttrs: {
       danth
       ramblurr
     ];
+
+    platforms =
+      (lib.intersectLists platforms.linux (
+        lib.platforms.arm ++ lib.platforms.aarch64 ++ lib.platforms.x86
+      ))
+      ++ (lib.intersectLists platforms.darwin (lib.platforms.aarch64 ++ lib.platforms.x86_64));
+
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
     mainProgram = "ocis";
   };
diff --git a/pkgs/by-name/oc/ocis-bin/update.sh b/pkgs/by-name/oc/ocis-bin/update.sh
new file mode 100644
index 000000000000..b6c1e2265b13
--- /dev/null
+++ b/pkgs/by-name/oc/ocis-bin/update.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+##!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts gnused nix coreutils
+
+set -eu -o pipefail
+
+
+latestVersion=$(curl -s ${GITHUB_TOKEN:+ -H "Authorization: Bearer $GITHUB_TOKEN"} https://api.github.com/repos/owncloud/ocis/releases?per_page=1 \
+    | jq -r ".[0].tag_name" \
+    | sed 's/^v//')
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; ocis-bin.version or (lib.getVersion ocis-bin)" | tr -d '"')
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "ocis-bin is up-to-date: $currentVersion"
+    exit 0
+fi
+
+function get_hash() {
+    local os=$1
+    local arch=$2
+    local version=$3
+
+    local pkg_hash=$(nix-prefetch-url --type sha256 \
+        https://github.com/owncloud/ocis/releases/download/v"${version}"/ocis-"${version}"-"${os}"-"${arch}")
+    nix hash to-sri "sha256:$pkg_hash"
+}
+
+
+update-source-version ocis-bin "$latestVersion" $(get_hash darwin arm64 "$latestVersion") --system="aarch64-darwin" --ignore-same-version
+update-source-version ocis-bin "$latestVersion" $(get_hash darwin amd64 "$latestVersion") --system="x86_64-darwin" --ignore-same-version
+update-source-version ocis-bin "$latestVersion" $(get_hash linux arm64 "$latestVersion") --system="aarch64-linux" --ignore-same-version
+update-source-version ocis-bin "$latestVersion" $(get_hash linux arm "$latestVersion") --system="armv7l-linux" --ignore-same-version
+update-source-version ocis-bin "$latestVersion" $(get_hash linux amd64 "$latestVersion") --system="x86_64-linux" --ignore-same-version
+update-source-version ocis-bin "$latestVersion" $(get_hash linux 386 "$latestVersion") --system="i686-linux" --ignore-same-version
