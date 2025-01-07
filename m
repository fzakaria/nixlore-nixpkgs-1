From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loopwm: 1.1.1 -> 1.2.0
Date: Tue, 07 Jan 2025 09:09:59 +0000
Message-ID: <371732.patch.d5f1d13dc22b@nixpkgs.nixlore.dev>
In-Reply-To: <371732@nixpkgs.nixlore.dev>
References: <371732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371732/commits/d5f1d13dc22b9866a57512959f6b713cd19c339c
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loopwm/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/loopwm/package.nix b/pkgs/by-name/lo/loopwm/package.nix
index 60976d6ae63b..b030fc537445 100644
--- a/pkgs/by-name/lo/loopwm/package.nix
+++ b/pkgs/by-name/lo/loopwm/package.nix
@@ -3,20 +3,24 @@
   lib,
   fetchurl,
   unzip,
+  makeWrapper,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "loopwm";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchurl {
     url = "https://github.com/MrKai77/Loop/releases/download/${finalAttrs.version}/Loop.zip";
-    hash = "sha256-eF8B4rmkyTtT0vWTcjdaNaWCHWSlPfS4uVV29L+wXiM=";
+    hash = "sha256-MofFucp/GUquU7Bx4gePIWSSrAqFUf0q59IM8MgJIPs=";
   };
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+  ];
 
   dontPatch = true;
   dontConfigure = true;
@@ -24,8 +28,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/Applications
+    mkdir -p $out/{Applications,bin}
     cp -r Loop.app $out/Applications
+    makeWrapper $out/Applications/Loop.app/Contents/MacOS/Loop $out/bin/loopwm \
+      --set LOOP_SKIP_UPDATE_CHECK 1
     runHook postInstall
   '';
 
@@ -38,6 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/MrKai77/Loop";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ matteopacini ];
+    mainProgram = "loopwm";
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
