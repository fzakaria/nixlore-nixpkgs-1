From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] waveterm: fix hash mismatch
Date: Tue, 19 Nov 2024 05:39:07 +0000
Message-ID: <357157.patch.bbedfbd065aa@nixpkgs.nixlore.dev>
In-Reply-To: <357157@nixpkgs.nixlore.dev>
References: <357157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357157/commits/bbedfbd065aaf48ae1a709010682e50aba56cefa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 78 ++++++++++++++++++----------
 pkgs/by-name/wa/waveterm/update.sh   | 16 ++++--
 2 files changed, 63 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index b5a335068c3b..b5be2b35e6bc 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -29,35 +29,14 @@
   udev,
   libGL,
   fetchzip,
+  unzip,
 }:
 
 let
+  inherit (stdenv.hostPlatform) system;
+  selectSystem = attrs: attrs.${system};
   pname = "waveterm";
   version = "0.9.2";
-
-  src =
-    let
-      inherit (stdenv.hostPlatform) system;
-      selectSystem = attrs: attrs.${system};
-      suffix = selectSystem {
-        x86_64-linux = "waveterm-linux-x64";
-        aarch64-linux = "waveterm-linux-arm64";
-        x86_64-darwin = "Wave-darwin-x64";
-        aarch64-darwin = "Wave-darwin-arm64";
-      };
-      hash = selectSystem {
-        x86_64-linux = "sha256-s6s/SfLNVwRN50OgqWTohHT8/rFuu4P3hpxfhA7kPOU=";
-        aarch64-linux = "sha256-dxQbTPvge3QY40rWKAOV/uuTPzHsfNk9USxICoF1CQM=";
-        x86_64-darwin = "sha256-/nedzsQxqLclK5uwOKZ/WgRwjoHDCxLuI+/T1B3cyJM=";
-        aarch64-darwin = "sha256-lBJEJHgBozrR+JF5jlbmuG2c0P19qmjJUhwlJtHqkRE=";
-      };
-    in
-    fetchzip {
-      url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/${suffix}-${version}.zip";
-      inherit hash;
-      stripRoot = false;
-    };
-
   passthru.updateScript = ./update.sh;
 
   desktopItems = [
@@ -104,12 +83,28 @@ let
     inherit
       pname
       version
-      src
       desktopItems
       meta
       passthru
       ;
 
+    src =
+      let
+        suffix = selectSystem {
+          x86_64-linux = "waveterm-linux-x64";
+          aarch64-linux = "waveterm-linux-arm64";
+        };
+        hash = selectSystem {
+          x86_64-linux = "sha256-s6s/SfLNVwRN50OgqWTohHT8/rFuu4P3hpxfhA7kPOU=";
+          aarch64-linux = "sha256-dxQbTPvge3QY40rWKAOV/uuTPzHsfNk9USxICoF1CQM=";
+        };
+      in
+      fetchzip {
+        url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/${suffix}-${version}.zip";
+        inherit hash;
+        stripRoot = false;
+      };
+
     nativeBuildInputs = [
       copyDesktopItems
       autoPatchelfHook
@@ -162,22 +157,49 @@ let
     '';
   };
 
-  darwin = stdenv.mkDerivation {
+  darwin = stdenv.mkDerivation rec {
     inherit
       pname
       version
-      src
       meta
       passthru
       ;
 
+    src =
+      let
+        suffix = selectSystem {
+          x86_64-darwin = "Wave-darwin-x64";
+          aarch64-darwin = "Wave-darwin-arm64";
+        };
+        hash = selectSystem {
+          x86_64-darwin = "sha256-5SJMLeAYk/m65hehsgDnlwS0JBLSgUP2Yx4iDtvtLS0=";
+          aarch64-darwin = "sha256-epadZvQKZtqBVUgkD76Aen752GSexYV2LQJOZ8+bcXk=";
+        };
+      in
+      fetchurl {
+        url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/${suffix}-${version}.zip";
+        inherit hash;
+      };
+
+    nativeBuildInputs = [
+      unzip
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      unzip ${src} -d ./
+
+      runHook postUnpack
+    '';
+
     sourceRoot = "Wave.app";
 
     installPhase = ''
       runHook preInstall
 
       mkdir -p $out/Applications/Wave.app
-      cp -R . $out/Applications/Wave.app
+      cp -r . $out/Applications/Wave.app
 
       runHook postInstall
     '';
diff --git a/pkgs/by-name/wa/waveterm/update.sh b/pkgs/by-name/wa/waveterm/update.sh
index 468477fa48f7..37eadc1edee6 100755
--- a/pkgs/by-name/wa/waveterm/update.sh
+++ b/pkgs/by-name/wa/waveterm/update.sh
@@ -1,7 +1,9 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts
 
-latestTag=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/wavetermdev/waveterm/releases/latest | jq -r ".tag_name")
+set -eou pipefail
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/wavetermdev/waveterm/releases/latest | jq -r ".tag_name")
 latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; waveterm.version" | tr -d '"')
 
@@ -12,13 +14,21 @@ if [[ "$latestVersion" == "$currentVersion" ]]; then
     echo "package is up-to-date"
     exit 0
 fi
+
 for i in \
     "x86_64-linux waveterm-linux-x64" \
-    "aarch64-linux waveterm-linux-arm64" \
+    "aarch64-linux waveterm-linux-arm64"; do
+    set -- $i
+    prefetch=$(nix-prefetch-url --unpack "https://github.com/wavetermdev/waveterm/releases/download/v$latestVersion/$2-$latestVersion.zip")
+    hash=$(nix hash convert --hash-algo sha256 --to sri $prefetch)
+    update-source-version waveterm $latestVersion $hash --system=$1 --ignore-same-version
+done
+
+for i in \
     "x86_64-darwin Wave-darwin-x64" \
     "aarch64-darwin Wave-darwin-arm64"; do
     set -- $i
-    prefetch=$(nix-prefetch-url --unpack "https://github.com/wavetermdev/waveterm/releases/download/v$latestVersion/$2-$latestVersion.zip")
+    prefetch=$(nix-prefetch-url "https://github.com/wavetermdev/waveterm/releases/download/v$latestVersion/$2-$latestVersion.zip")
     hash=$(nix hash convert --hash-algo sha256 --to sri $prefetch)
     update-source-version waveterm $latestVersion $hash --system=$1 --ignore-same-version
 done
