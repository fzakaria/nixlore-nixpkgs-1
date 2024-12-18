From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] avalonia-ilspy: format file
Date: Wed, 18 Dec 2024 04:49:32 +0000
Message-ID: <366067.patch.aa268be09ae0@nixpkgs.nixlore.dev>
In-Reply-To: <366067@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067/commits/aa268be09ae057fffc4a6cbcada68c6865ede8f0
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/avalonia-ilspy/default.nix           | 95 +++++++++++--------
 1 file changed, 56 insertions(+), 39 deletions(-)

diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 4413f853b011..72b558fe4d9a 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -1,23 +1,24 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, buildDotnetModule
-, dotnetCorePackages
-, libX11
-, libICE
-, libSM
-, libXi
-, libXcursor
-, libXext
-, libXrandr
-, fontconfig
-, glew
-, makeDesktopItem
-, copyDesktopItems
-, icoutils
-, bintools
-, fixDarwinDylibNames
-, autoSignDarwinBinariesHook
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
+  libX11,
+  libICE,
+  libSM,
+  libXi,
+  libXcursor,
+  libXext,
+  libXrandr,
+  fontconfig,
+  glew,
+  makeDesktopItem,
+  copyDesktopItems,
+  icoutils,
+  bintools,
+  fixDarwinDylibNames,
+  autoSignDarwinBinariesHook,
 }:
 
 buildDotnetModule rec {
@@ -36,11 +37,18 @@ buildDotnetModule rec {
     ./remove-broken-sources.patch
   ];
 
-  nativeBuildInputs = [
-    copyDesktopItems
-    icoutils
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ bintools fixDarwinDylibNames ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [ autoSignDarwinBinariesHook ];
+  nativeBuildInputs =
+    [
+      copyDesktopItems
+      icoutils
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      bintools
+      fixDarwinDylibNames
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      autoSignDarwinBinariesHook
+    ];
 
   buildInputs = [
     # Dependencies of nuget packages w/ native binaries
@@ -61,18 +69,20 @@ buildDotnetModule rec {
     glew
   ];
 
-  postInstall = ''
-    icotool --icon -x ILSpy/ILSpy.ico
-    for i in 16 32 48 256; do
-      size=''${i}x''${i}
-      install -Dm444 *_''${size}x32.png $out/share/icons/hicolor/$size/apps/ILSpy.png
-    done
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install -Dm444 ILSpy/Info.plist $out/Applications/ILSpy.app/Contents/Info.plist
-    install -Dm444 ILSpy/ILSpy.icns $out/Applications/ILSpy.app/Contents/Resources/ILSpy.icns
-    mkdir -p $out/Applications/ILSpy.app/Contents/MacOS
-    ln -s $out/bin/ILSpy $out/Applications/ILSpy.app/Contents/MacOS/ILSpy
-  '';
+  postInstall =
+    ''
+      icotool --icon -x ILSpy/ILSpy.ico
+      for i in 16 32 48 256; do
+        size=''${i}x''${i}
+        install -Dm444 *_''${size}x32.png $out/share/icons/hicolor/$size/apps/ILSpy.png
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      install -Dm444 ILSpy/Info.plist $out/Applications/ILSpy.app/Contents/Info.plist
+      install -Dm444 ILSpy/ILSpy.icns $out/Applications/ILSpy.app/Contents/Resources/ILSpy.icns
+      mkdir -p $out/Applications/ILSpy.app/Contents/MacOS
+      ln -s $out/bin/ILSpy $out/Applications/ILSpy.app/Contents/MacOS/ILSpy
+    '';
 
   dotnet-sdk = dotnetCorePackages.sdk_6_0;
   dotnet-runtime = dotnetCorePackages.runtime_6_0;
@@ -108,8 +118,15 @@ buildDotnetModule rec {
       lgpl21Only
       mspl
     ];
-    sourceProvenance = with sourceTypes; [ fromSource binaryBytecode binaryNativeCode ];
-    maintainers = with maintainers; [ AngryAnt emilytrau ];
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode
+      binaryNativeCode
+    ];
+    maintainers = with maintainers; [
+      AngryAnt
+      emilytrau
+    ];
     mainProgram = "ILSpy";
   };
 }
