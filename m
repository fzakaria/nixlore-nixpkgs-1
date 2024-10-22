From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surfer: build on darwin
Date: Tue, 22 Oct 2024 14:27:20 +0000
Message-ID: <350495.patch.9b8462527744@nixpkgs.nixlore.dev>
In-Reply-To: <350495@nixpkgs.nixlore.dev>
References: <350495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350495/commits/9b846252774416c9999f0aa968411b9a05db39d4
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfer/package.nix | 36 ++++++++++++++++++++++++++----
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
index 52fc985cf0c9..1219c7a599db 100644
--- a/pkgs/by-name/su/surfer/package.nix
+++ b/pkgs/by-name/su/surfer/package.nix
@@ -11,8 +11,11 @@
   libX11,
   libXcursor,
   libXi,
+  libiconv,
   stdenv,
   makeWrapper,
+  darwin,
+  writeDarwinBundle,
   zenity,
 }:
 rustPlatform.buildRustPackage rec {
@@ -29,14 +32,31 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    autoPatchelfHook
     makeWrapper
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
   ];
 
   buildInputs = [
     openssl
     stdenv.cc.cc.lib
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (
+    [ libiconv ]
+    ++ (with darwin.apple_sdk.frameworks; [
+      SystemConfiguration
+      Security
+      AppKit
+      Foundation
+      CoreFoundation
+      OpenGL
+      CoreServices
+      QuartzCore
+      ApplicationServices
+      CoreGraphics
+      CoreVideo
+      Carbon
+      CoreData
+    ]));
 
   # Wayland and X11 libs are required at runtime since winit uses dlopen
   runtimeDependencies = [
@@ -60,9 +80,17 @@ rustPlatform.buildRustPackage rec {
   # Avoid the network attempt from skia. See: https://github.com/cargo2nix/cargo2nix/issues/318
   doCheck = false;
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/surfer \
       --prefix PATH : ${lib.makeBinPath [ zenity ]}
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications/Surfer.app/Contents/MacOS"
+
+    ${writeDarwinBundle}/bin/write-darwin-bundle "$out" "Surfer" "unused"
+    mv $out/bin/surfer $out/Applications/Surfer.app/Contents/MacOS/Surfer
+    wrapProgram $out/Applications/Surfer.app/Contents/MacOS/Surfer \
+      --prefix PATH : ${lib.makeBinPath [ zenity ]}
+    ln -s $out/Applications/Surfer.app/Contents/MacOS/Surfer $out/bin/surfer
   '';
 
   meta = {
@@ -71,7 +99,7 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://gitlab.com/surfer-project/surfer/-/releases/v${version}";
     license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [ hakan-demirli ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "surfer";
   };
 }
