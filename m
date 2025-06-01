From: "Mateusz Galazyn" <carbolymer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duplicati: 2.1.0.2 -> 2.1.0.5
Date: Sun, 01 Jun 2025 11:07:38 +0000
Message-ID: <412906.patch.c8ca634107be@nixpkgs.nixlore.dev>
In-Reply-To: <412906@nixpkgs.nixlore.dev>
References: <412906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412906/commits/c8ca634107be32a9fa32e860cb3741ac5546ac52
X-GitHub-Login: carbolymer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicati/package.nix | 72 ++++++++++++++++++---------
 1 file changed, 49 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index aaef3d602b0d..803bada022dd 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -2,44 +2,70 @@
   lib,
   stdenv,
   fetchzip,
-  mono,
-  sqlite,
-  makeWrapper,
+  autoPatchelfHook,
+  gcc-unwrapped,
+  zlib,
+  lttng-ust_2_12,
+  icu,
+  openssl,
+  makeBinaryWrapper,
 }:
 
+let
+  _supportedPlatforms = {
+    "armv7l-linux" = "linux-arm7";
+    "x86_64-linux" = "linux-x64";
+    "aarch64-linux" = "linux-arm64";
+  };
+  _platform = _supportedPlatforms."${stdenv.hostPlatform.system}";
+  # nix hash convert --to sri "sha256:`nix-prefetch-url --unpack https://updates.duplicati.com/stable/duplicati-2.1.0.5_stable_2025-03-04-linux-arm64-cli.zip`"
+  _fileHashForSystem = {
+    "armv7l-linux" = "sha256-FQQ07M0rwvxNkHPW6iK5WBTKgFrZ4LOP4vgINfmtq4k=";
+    "x86_64-linux" = "sha256-1QspF/A3hOtqd8bVbSqClJIHUN9gBrd18J5qvZJLkQE=";
+    "aarch64-linux" = "sha256-mSNInaCkNf1MBZK2M42SjJnYRtB5SyGMvSGSn5oH1Cs=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
+  # TODO build duplicati from source https://github.com/duplicati/duplicati/blob/master/.github/workflows/build-packages.yml
   pname = "duplicati";
-  version = "2.1.0.2";
-  channel = "beta";
-  build_date = "2024-11-29";
+  version = "2.1.0.5";
+  channel = "stable";
+  buildDate = "2025-03-04";
 
   src = fetchzip {
     url =
       with finalAttrs;
-      "https://github.com/duplicati/duplicati/releases/download/v${version}-${version}_${channel}_${build_date}/duplicati-${version}_${channel}_${build_date}.zip";
-    hash = "sha256-LmW6yGutxP33ghFqyOLKrGDNCQdr8DDFn/IHigsLpzA=";
-    stripRoot = false;
+      "https://updates.duplicati.com/stable/duplicati-${version}_${channel}_${buildDate}-${_platform}-cli.zip";
+    hash = _fileHashForSystem."${stdenv.hostPlatform.system}";
+    stripRoot = true;
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeBinaryWrapper
+  ];
+  buildInputs = [
+    gcc-unwrapped
+    zlib
+    lttng-ust_2_12
+  ];
 
   installPhase = ''
-    mkdir -p $out/{bin,share/duplicati-${finalAttrs.version}}
-    cp -r * $out/share/duplicati-${finalAttrs.version}
-    makeWrapper "${lib.getExe mono}" $out/bin/duplicati-cli \
-      --add-flags "$out/share/duplicati-${finalAttrs.version}/Duplicati.CommandLine.exe" \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          sqlite
-        ]
-      }
-    makeWrapper "${lib.getExe mono}" $out/bin/duplicati-server \
-      --add-flags "$out/share/duplicati-${finalAttrs.version}/Duplicati.Server.exe" \
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    cp -r * "$out/share/"
+    for file in $out/share/duplicati-*; do
+      makeBinaryWrapper "$file" "$out/bin/$(basename $file)" \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
-          sqlite
+          icu
+          openssl
         ]
       }
+    done
+
+    runHook postInstall
   '';
 
   meta = {
@@ -51,6 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
       bot-wxt1221
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    platforms = lib.platforms.all;
+    platforms = builtins.attrNames _supportedPlatforms;
   };
 })
