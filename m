From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockutil: 3.0.2 -> 3.1.3
Date: Sun, 03 Mar 2024 14:57:48 +0000
Message-ID: <293032.patch.1e8685d34116@nixpkgs.nixlore.dev>
In-Reply-To: <293032@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032/commits/1e8685d3411639326ef6be778e6d5b06b3be7c9a
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kcrawford/dockutil/compare/3.0.2...3.1.3
---
 pkgs/os-specific/darwin/dockutil/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
index 5e4187f07280..5d558a2cc2e3 100644
--- a/pkgs/os-specific/darwin/dockutil/default.nix
+++ b/pkgs/os-specific/darwin/dockutil/default.nix
@@ -1,28 +1,25 @@
 { lib, stdenv, fetchurl, libarchive, p7zip }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dockutil";
-  version = "3.0.2";
+  version = "3.1.3";
 
   src = fetchurl {
     url =
-      "https://github.com/kcrawford/dockutil/releases/download/${version}/dockutil-${version}.pkg";
-    sha256 = "175137ea747e83ed221d60b18b712b256ed31531534cde84f679487d337668fd";
+      "https://github.com/kcrawford/dockutil/releases/download/${finalAttrs.version}/dockutil-${finalAttrs.version}.pkg";
+    hash = "sha256-9g24Jz/oDXxIJFiL7bU4pTh2dcORftsAENq59S0/JYI=";
   };
 
   dontBuild = true;
 
   nativeBuildInputs = [ libarchive p7zip ];
 
-  unpackPhase = ''
-    7z x $src
-    bsdtar -xf Payload~
-  '';
+  unpackCmd = "7z x -so $src | bsdtar -x";
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
     mkdir -p $out/usr/local/bin
-    install -Dm755 usr/local/bin/dockutil -t $out/usr/local/bin
+    install -Dm755 local/bin/dockutil -t $out/usr/local/bin
     ln -rs $out/usr/local/bin/dockutil $out/bin/dockutil
     runHook postInstall
   '';
@@ -31,7 +28,9 @@ stdenv.mkDerivation rec {
     description = "Tool for managing dock items";
     homepage = "https://github.com/kcrawford/dockutil";
     license = licenses.asl20;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ tboerger ];
+    mainProgram = "dockutil";
     platforms = platforms.darwin;
   };
-}
+})
