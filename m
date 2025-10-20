From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_furmark_2.3.0.0_=E2=86=92_2.7.0.0?=
Date: Mon, 20 Oct 2025 16:41:05 +0000
Message-ID: <391384.c3422868998@nixpkgs.nixlore.dev>
In-Reply-To: <391384@nixpkgs.nixlore.dev>
References: <391384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391384#issuecomment-3422868998
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried updating it to 2.10.0, the GUI version opens, but the "run benchmark" button does nothing, unfortunately. The CLI binary still crashes with the same error. The 2.9.0 seems not to support the `enable_traces` option in `init0.xml`

```diff
diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index c4a4f2b18e62..61116d3608f7 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -2,7 +2,6 @@
   autoPatchelfHook,
   copyDesktopItems,
   fetchurl,
-  fetchzip,
   lib,
   libGL,
   libGLU,
@@ -11,42 +10,32 @@
   makeWrapper,
   stdenv,
   testers,
+  p7zip,
   vulkan-loader,
 }:
 
 let
   description = "OpenGL and Vulkan Benchmark and Stress Test";
 
-  versions = {
-    "x86_64-linux" = "2.3.0.0";
-    "aarch64-linux" = "2.3.0.0";
-    "i686-linux" = "2.0.16";
-  };
-
   sources = {
     "x86_64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.x86_64-linux}_linux64.zip";
-      hash = "sha256-9xwnOo8gh6XlX2uTwvEorXsx9FafaeCyCPPPJLJGeuE=";
+      url = "https://gpumagick.com/downloads/files/2025/fm2/2_10_dbc69dd0a08da5ff09169a4fc759ddaa/FurMark_2.10.0_linux64.7z";
+      hash = "sha256-5r220HztV490R51EL1MSP9SeDlmJgHOQ/JLdaNrFhUI=";
     };
     "aarch64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.x86_64-linux}_rpi64.zip";
-      hash = "sha256-az4prQbg9I+6rt2y1OTy3t21/VHyZS++57r4Ahe3fcQ=";
-    };
-    "i686-linux" = {
-      url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.i686-linux}_linux32.zip";
-      hash = "sha256-yXd90FgL3WbTga5x0mXT40BonA2NQtqLzRVzn4s4lLc=";
+      url = "https://gpumagick.com/downloads/files/2025/fm2/2_10_dbc69dd0a08da5ff09169a4fc759ddaa/FurMark_2.10.0_arm64.7z";
+      hash = "";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "furmark";
-  version =
-    versions.${stdenv.hostPlatform.system}
-      or (throw "Furmark is not available on ${stdenv.hostPlatform.system}");
+  version = "2.10.0";
 
-  src = fetchzip sources.${stdenv.hostPlatform.system};
+  src = fetchurl sources.${stdenv.hostPlatform.system};
 
   nativeBuildInputs = [
+    p7zip
     autoPatchelfHook
     copyDesktopItems
     makeWrapper
@@ -64,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/furmark
     cp -rp * $out/share/furmark
 
+    substituteInPlace $out/share/furmark/init0.xml \
+      --replace-fail 'enable_traces="1"' 'enable_traces="0"'
+
     mkdir -p $out/bin
     for i in $(find $out/share/furmark -maxdepth 1 -type f -executable); do
       ln -s "$i" "$out/bin/$(basename "$i")"
@@ -106,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ surfaceflinger ];
     platforms = [
       "aarch64-linux"
-      "i686-linux"
       "x86_64-linux"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
