From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archi: Migrate to by-name
Date: Tue, 25 Mar 2025 01:15:39 +0000
Message-ID: <392930.patch.5a0a6d62c178@nixpkgs.nixlore.dev>
In-Reply-To: <392930@nixpkgs.nixlore.dev>
References: <392930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392930/commits/5a0a6d62c1787971e91227f6aa17892c2028cb37
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archi/package.nix | 85 +++++++++++++++++++++++++++++++
 pkgs/by-name/ar/archi/update.sh   | 25 +++++++++
 pkgs/tools/misc/archi/default.nix | 85 -------------------------------
 pkgs/tools/misc/archi/update.sh   | 25 ---------
 pkgs/top-level/all-packages.nix   |  4 --
 5 files changed, 110 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/ar/archi/package.nix
 create mode 100755 pkgs/by-name/ar/archi/update.sh
 delete mode 100644 pkgs/tools/misc/archi/default.nix
 delete mode 100755 pkgs/tools/misc/archi/update.sh

diff --git a/pkgs/by-name/ar/archi/package.nix b/pkgs/by-name/ar/archi/package.nix
new file mode 100644
index 000000000000..72b24437a69b
--- /dev/null
+++ b/pkgs/by-name/ar/archi/package.nix
@@ -0,0 +1,85 @@
+{ lib, stdenv
+, fetchurl
+, autoPatchelfHook
+, makeWrapper
+, jdk
+, libsecret
+, glib
+, webkitgtk_4_0
+, wrapGAppsHook3
+, _7zz
+, nixosTests
+}:
+
+stdenv.mkDerivation rec {
+  pname = "Archi";
+  version = "5.5.0";
+
+  src = {
+    "x86_64-linux" = fetchurl {
+      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Linux64-${version}.tgz";
+      hash = "sha256-DLYgfYzSsxW4JZfWM+EU8icY+DvMMkvrIkj4NMiNBL0=";
+    };
+    "x86_64-darwin" = fetchurl {
+      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-${version}.dmg";
+      hash = "sha256-BeQPTsY4pgCsoE4P+dMKE+P3UP+8WiUTbiWFespkzsk=";
+    };
+    "aarch64-darwin" = fetchurl {
+      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-Silicon-${version}.dmg";
+      hash = "sha256-g5FFgv7w4Hs26GlUXCpV3VQjNrWd355vtxt6FD84DWg=";
+    };
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  buildInputs = [
+    libsecret
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook3
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    _7zz
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  sourceRoot = if stdenv.hostPlatform.isDarwin then "." else null;
+
+  installPhase =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      ''
+        mkdir -p $out/bin $out/libexec
+        for f in configuration features p2 plugins Archi.ini; do
+          cp -r $f $out/libexec
+        done
+
+        install -D -m755 Archi $out/libexec/Archi
+        makeWrapper $out/libexec/Archi $out/bin/Archi \
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ glib webkitgtk_4_0 ])} \
+          --set WEBKIT_DISABLE_DMABUF_RENDERER 1 \
+          --prefix PATH : ${jdk}/bin
+      ''
+    else
+      ''
+        mkdir -p "$out/Applications"
+        mv Archi.app "$out/Applications/"
+      '';
+
+  passthru.updateScript = ./update.sh;
+
+  passthru.tests = { inherit (nixosTests) archi; };
+
+  meta = with lib; {
+    description = "ArchiMate modelling toolkit";
+    longDescription = ''
+      Archi is an open source modelling toolkit to create ArchiMate
+      models and sketches.
+    '';
+    homepage = "https://www.archimatetool.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.mit;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ earldouglas paumr ];
+    mainProgram = "Archi";
+  };
+}
diff --git a/pkgs/by-name/ar/archi/update.sh b/pkgs/by-name/ar/archi/update.sh
new file mode 100755
index 000000000000..d405a188d3d0
--- /dev/null
+++ b/pkgs/by-name/ar/archi/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq coreutils common-updater-scripts
+
+latestVersion=$(curl "https://api.github.com/repos/archimatetool/archi/tags" | jq -r '.[0].name' | tail -c +9)
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; archi.version or (lib.getVersion archi)" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+for i in \
+    "aarch64-darwin Archi-Mac-Silicon-$latestVersion.dmg" \
+    "x86_64-darwin Archi-Mac-$latestVersion.dmg" \
+    "x86_64-linux Archi-Linux64-$latestVersion.tgz"
+do
+    set -- $i
+    prefetch=$(nix-prefetch-url https://www.archimatetool.com/downloads/archi/$latestVersion/$2)
+    hash=$(nix-hash --type sha256 --to-sri $prefetch)
+
+    update-source-version archi $latestVersion $hash --system=$1 --ignore-same-version
+done
diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
deleted file mode 100644
index 72b24437a69b..000000000000
--- a/pkgs/tools/misc/archi/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, autoPatchelfHook
-, makeWrapper
-, jdk
-, libsecret
-, glib
-, webkitgtk_4_0
-, wrapGAppsHook3
-, _7zz
-, nixosTests
-}:
-
-stdenv.mkDerivation rec {
-  pname = "Archi";
-  version = "5.5.0";
-
-  src = {
-    "x86_64-linux" = fetchurl {
-      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Linux64-${version}.tgz";
-      hash = "sha256-DLYgfYzSsxW4JZfWM+EU8icY+DvMMkvrIkj4NMiNBL0=";
-    };
-    "x86_64-darwin" = fetchurl {
-      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-${version}.dmg";
-      hash = "sha256-BeQPTsY4pgCsoE4P+dMKE+P3UP+8WiUTbiWFespkzsk=";
-    };
-    "aarch64-darwin" = fetchurl {
-      url = "https://www.archimatetool.com/downloads/archi/${version}/Archi-Mac-Silicon-${version}.dmg";
-      hash = "sha256-g5FFgv7w4Hs26GlUXCpV3VQjNrWd355vtxt6FD84DWg=";
-    };
-  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  buildInputs = [
-    libsecret
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    wrapGAppsHook3
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    _7zz
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook
-  ];
-
-  sourceRoot = if stdenv.hostPlatform.isDarwin then "." else null;
-
-  installPhase =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      ''
-        mkdir -p $out/bin $out/libexec
-        for f in configuration features p2 plugins Archi.ini; do
-          cp -r $f $out/libexec
-        done
-
-        install -D -m755 Archi $out/libexec/Archi
-        makeWrapper $out/libexec/Archi $out/bin/Archi \
-          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ glib webkitgtk_4_0 ])} \
-          --set WEBKIT_DISABLE_DMABUF_RENDERER 1 \
-          --prefix PATH : ${jdk}/bin
-      ''
-    else
-      ''
-        mkdir -p "$out/Applications"
-        mv Archi.app "$out/Applications/"
-      '';
-
-  passthru.updateScript = ./update.sh;
-
-  passthru.tests = { inherit (nixosTests) archi; };
-
-  meta = with lib; {
-    description = "ArchiMate modelling toolkit";
-    longDescription = ''
-      Archi is an open source modelling toolkit to create ArchiMate
-      models and sketches.
-    '';
-    homepage = "https://www.archimatetool.com/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.mit;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ earldouglas paumr ];
-    mainProgram = "Archi";
-  };
-}
diff --git a/pkgs/tools/misc/archi/update.sh b/pkgs/tools/misc/archi/update.sh
deleted file mode 100755
index d405a188d3d0..000000000000
--- a/pkgs/tools/misc/archi/update.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq coreutils common-updater-scripts
-
-latestVersion=$(curl "https://api.github.com/repos/archimatetool/archi/tags" | jq -r '.[0].name' | tail -c +9)
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; archi.version or (lib.getVersion archi)" | tr -d '"')
-
-echo "latest  version: $latestVersion"
-echo "current version: $currentVersion"
-
-if [[ "$latestVersion" == "$currentVersion" ]]; then
-    echo "package is up-to-date"
-    exit 0
-fi
-
-for i in \
-    "aarch64-darwin Archi-Mac-Silicon-$latestVersion.dmg" \
-    "x86_64-darwin Archi-Mac-$latestVersion.dmg" \
-    "x86_64-linux Archi-Linux64-$latestVersion.tgz"
-do
-    set -- $i
-    prefetch=$(nix-prefetch-url https://www.archimatetool.com/downloads/archi/$latestVersion/$2)
-    hash=$(nix-hash --type sha256 --to-sri $prefetch)
-
-    update-source-version archi $latestVersion $hash --system=$1 --ignore-same-version
-done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bed93f186b43..a77d675eb4fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1131,8 +1131,6 @@ with pkgs;
 
   yarn-lock-converter = callPackage ../tools/package-management/yarn-lock-converter { };
 
-  archi = callPackage ../tools/misc/archi { };
-
   breitbandmessung = callPackage ../applications/networking/breitbandmessung {
     electron = electron_34;
   };
@@ -14027,8 +14025,6 @@ with pkgs;
 
   ledger-web = callPackage ../applications/office/ledger-web { };
 
-  lightburn = callPackage ../applications/graphics/lightburn { };
-
   lighthouse-steamvr = callPackage ../tools/misc/lighthouse-steamvr {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
