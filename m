From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_furmark_2.3.0.0_=E2=86=92_2.7.0.0?=
Date: Sat, 12 Apr 2025 23:20:36 +0000
Message-ID: <391384.c2799080935@nixpkgs.nixlore.dev>
In-Reply-To: <391384@nixpkgs.nixlore.dev>
References: <391384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391384#issuecomment-2799080935
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[62107] openat(4294967196, "/nix/store/i26455cvf0wxb7nd8m75icg73fcj3g35-furmark-2.7.0.0/share/furmark/_geexlab_log.txt", 577) = -30
Child 62107 terminated by signal SIGSEGV
```
Still broken I guess. If someone might have a clue on how to fix that, I'll attach the diff below.

btw, the cli version works after adding `--disable-traces` eg.

```
./result/bin/furmark --disable-traces --demo furmark-vk
```
it's not available in the gui though.

```
diff --git i/pkgs/by-name/fu/furmark/package.nix w/pkgs/by-name/fu/furmark/package.nix
index adc2f9dc66d4..cf40cf8996ce 100644
--- i/pkgs/by-name/fu/furmark/package.nix
+++ w/pkgs/by-name/fu/furmark/package.nix
@@ -11,42 +11,37 @@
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
+  version = "2.7.0.0";

   sources = {
     "x86_64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.x86_64-linux}_linux64.zip";
-      hash = "sha256-9xwnOo8gh6XlX2uTwvEorXsx9FafaeCyCPPPJLJGeuE=";
+      url = "https://gpumagick.com/downloads/files/2025/fm2/FurMark_${version}_linux64.7z";
+      hash = "sha256-q0gtWBFaqPszI5IQKlylr4dG7OODzAnzm5DPXBqZr60=";
     };
     "aarch64-linux" = {
-      url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.x86_64-linux}_rpi64.zip";
-      hash = "sha256-az4prQbg9I+6rt2y1OTy3t21/VHyZS++57r4Ahe3fcQ=";
-    };
-    "i686-linux" = {
-      url = "https://gpumagick.com/downloads/files/2024/furmark2/FurMark_${versions.i686-linux}_linux32.zip";
-      hash = "sha256-yXd90FgL3WbTga5x0mXT40BonA2NQtqLzRVzn4s4lLc=";
+      url = "https://gpumagick.com/downloads/files/2025/fm2/FurMark_${version}_arm64.7z";
+      hash = "sha256-az4prQbg9I+6rt2y1OTy3t21/VHyZS++57r4Ahe3fcq=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "furmark";
-  version =
-    versions.${stdenv.hostPlatform.system}
-      or (throw "Furmark is not available on ${stdenv.hostPlatform.system}");
+  inherit version;

-  src = fetchzip sources.${stdenv.hostPlatform.system};
+  src =
+    fetchurl
+      sources.${stdenv.hostPlatform.system}
+        or (throw "Furmark is not available on ${stdenv.hostPlatform.system}");

   nativeBuildInputs = [
+    p7zip
     autoPatchelfHook
     copyDesktopItems
     makeWrapper
@@ -105,7 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ surfaceflinger ];
     platforms = [
       "aarch64-linux"
-      "i686-linux"
       "x86_64-linux"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
