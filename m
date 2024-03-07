From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zephyr-sdk: init at 0.16.5-1
Date: Thu, 07 Mar 2024 16:52:51 +0000
Message-ID: <294092.patch.2b6c33b5ee73@nixpkgs.nixlore.dev>
In-Reply-To: <294092@nixpkgs.nixlore.dev>
References: <294092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294092/commits/2b6c33b5ee7376ca69bdd15474227845ef66e9c9
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: mib <mib@mib.dev>
Co-authored-by: Artemis Tosini <me@artem.ist>
Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
Co-authored-by: rndmono
---
 pkgs/by-name/ze/zephyr-sdk/package.nix | 46 ++++++++++++++++++++++++
 pkgs/by-name/ze/zephyr-sdk/src.json    | 21 +++++++++++
 pkgs/by-name/ze/zephyr-sdk/update.nix  | 50 ++++++++++++++++++++++++++
 3 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/ze/zephyr-sdk/package.nix
 create mode 100644 pkgs/by-name/ze/zephyr-sdk/src.json
 create mode 100644 pkgs/by-name/ze/zephyr-sdk/update.nix

diff --git a/pkgs/by-name/ze/zephyr-sdk/package.nix b/pkgs/by-name/ze/zephyr-sdk/package.nix
new file mode 100644
index 000000000000..62a1166e7b68
--- /dev/null
+++ b/pkgs/by-name/ze/zephyr-sdk/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchurl
+, python3
+, autoPatchelfHook
+, callPackage
+}:
+
+let
+  srcjson = builtins.fromJSON (builtins.readFile ./src.json);
+in stdenv.mkDerivation (finalAttrs: {
+  pname = "zephyr-sdk";
+  inherit (srcjson) version;
+
+  src = fetchurl (srcjson.tar.${stdenv.hostPlatform.system});
+
+  nativeBuildInputs = [
+    stdenv.cc.cc
+    python3
+  ] ++ lib.optional stdenv.isLinux autoPatchelfHook;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    cp -r . $out
+    runHook postInstall
+  '';
+
+  passthru.updateScript = callPackage ./update.nix { };
+
+  meta = with lib; {
+    homepage = "https://github.com/zephyrproject-rtos/sdk-ng";
+    description = "Collection of compilers and tools for the Zephyr RTOS";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    # dont build on hydra, big binary distribution
+    hydraPlatforms = [ ];
+    maintainers = with maintainers; [ mib ];
+    sourceProvenance = with sourceTypes; [
+      binaryFirmware
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/by-name/ze/zephyr-sdk/src.json b/pkgs/by-name/ze/zephyr-sdk/src.json
new file mode 100644
index 000000000000..c2f8a80b6bfa
--- /dev/null
+++ b/pkgs/by-name/ze/zephyr-sdk/src.json
@@ -0,0 +1,21 @@
+{
+  "version": "0.16.5-1",
+  "tar": {
+    "x86_64-linux": {
+      "url": "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v0.16.5-1/zephyr-sdk-0.16.5-1_linux-x86_64.tar.xz",
+      "hash": "sha512-qk6qY7xAenAgbgbf3atHtuzLfph5iZ7L/MB3L+JsfKdfgJBKn2QI5II82AKVnwgM6h0a7vXm1M0P6dPGsOObjA=="
+    },
+    "aarch64-linux": {
+      "url": "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v0.16.5-1/zephyr-sdk-0.16.5-1_linux-aarch64.tar.xz",
+      "hash": "sha512-A3eXKM5q/7E+ZiizI7D5jfz1dy96MotLvfhru7FxNvwH6EwuF+vdTbEwEJN8iWzvep1LVOGFmGXxVOs7JIwNPw=="
+    },
+    "x86_64-darwin": {
+      "url": "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v0.16.5-1/zephyr-sdk-0.16.5-1_macos-x86_64.tar.xz",
+      "hash": "sha512-yJu/2g2HYl+alpG64jTc1pRzNVqzBL4JB6N4wWeEdFLklmXqLQWgkKkNzjOfHmVQUnl4OyNotFlgkl1ap1XIcg=="
+    },
+    "aarch64-darwin": {
+      "url": "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v0.16.5-1/zephyr-sdk-0.16.5-1_macos-aarch64.tar.xz",
+      "hash": "sha512-E9fGPW0MbsWza4hjnZY/u9WjYbUJwsU+/7Nmm5ROvcoo6DRT6ReFldhq9yOPww9LsEDYOlqfcIlQnu5jpOvMbg=="
+    }
+  }
+}
diff --git a/pkgs/by-name/ze/zephyr-sdk/update.nix b/pkgs/by-name/ze/zephyr-sdk/update.nix
new file mode 100644
index 000000000000..f51ba5badcfe
--- /dev/null
+++ b/pkgs/by-name/ze/zephyr-sdk/update.nix
@@ -0,0 +1,50 @@
+{ writeScript, lib, curl, runtimeShell, jq, coreutils, moreutils, nix, gnused }:
+
+writeScript "update-zephyr-sdk" ''
+  #!${runtimeShell}
+  PATH=${lib.makeBinPath [ jq curl nix coreutils moreutils gnused ]}
+
+  set -euo pipefail
+  set -x
+
+  tmpDir=$(mktemp -d)
+  srcJson=pkgs/by-name/ze/zephyr-sdk/src.json
+  jsonPath="$tmpDir"/latest
+
+  oldVersion=$(jq -r .version < "$srcJson")
+
+  curl https://api.github.com/repos/zephyrproject-rtos/sdk-ng/releases/latest > "$jsonPath"
+
+  newVersion=$(cat "$jsonPath" | jq -r .tag_name | sed s/^v//)
+
+  if [[ "$oldVersion" == "$newVersion" ]]; then
+    echo "version did not change"
+    exit 0
+  fi
+
+  function getDownloadUrl() {
+    platform=$1
+    cat $jsonPath | jq -r ".assets[] | select(.name==\"zephyr-sdk-''${newVersion}_''${platform}.tar.xz\") | .browser_download_url"
+  }
+
+  function setJsonKey() {
+    jq "$1 = \"$2\"" "$srcJson" | sponge "$srcJson"
+  }
+
+  function updatePlatform() {
+    nixPlatform="$1"
+    upstreamPlatform="$2"
+    url=$(getDownloadUrl $upstreamPlatform)
+    hash=$(nix-prefetch-url "$url" --type sha512)
+    sriHash=$(nix hash to-sri --type sha512 $hash)
+    setJsonKey .tar[\""$nixPlatform"\"].url "$url"
+    setJsonKey .tar[\""$nixPlatform"\"].hash "$sriHash"
+  }
+
+  updatePlatform x86_64-linux linux-x86_64
+  updatePlatform aarch64-linux linux-aarch64
+  updatePlatform x86_64-darwin macos-x86_64
+  updatePlatform aarch64-darwin macos-aarch64
+  setJsonKey .version "$newVersion"
+  echo "Updated to $newVersion"
+''
