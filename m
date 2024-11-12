From: "Massimo Gengarelli" <massimo.gengarelli@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass: fix login failures caused by missing TLS certificates
Date: Tue, 12 Nov 2024 09:52:03 +0000
Message-ID: <355388.patch.e09ef55467a9@nixpkgs.nixlore.dev>
In-Reply-To: <355388@nixpkgs.nixlore.dev>
References: <355388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355388/commits/e09ef55467a909d7c87c4b32de1478fbc9365b5c
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using ASAR, we need to hardcode the path where the assets will be
found, otherwise it won't work.
---
 pkgs/by-name/pr/proton-pass/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
index 82ab6501009e..954126d7e91d 100644
--- a/pkgs/by-name/pr/proton-pass/package.nix
+++ b/pkgs/by-name/pr/proton-pass/package.nix
@@ -25,11 +25,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     asar
   ];
 
-  # Rebuild the ASAR archive with the assets embedded
+  # Rebuild the ASAR archive, hardcoding the resourcesPath
   preInstall = ''
     asar extract usr/lib/proton-pass/resources/app.asar tmp
-    cp -r usr/lib/proton-pass/resources/assets/ tmp/
     rm usr/lib/proton-pass/resources/app.asar
+    substituteInPlace tmp/.webpack/main/index.js \
+      --replace-fail "process.resourcesPath" "'$out/share/proton-pass'"
     asar pack tmp/ usr/lib/proton-pass/resources/app.asar
     rm -fr tmp
   '';
@@ -38,7 +39,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
     mkdir -p $out/share/proton-pass
     cp -r usr/share/ $out/
-    cp -r usr/lib/proton-pass/resources/app.asar $out/share/proton-pass/
+    cp -r usr/lib/proton-pass/resources/{app.asar,assets} $out/share/proton-pass/
     runHook postInstall
   '';
 
@@ -46,6 +47,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper ${lib.getExe electron} $out/bin/proton-pass \
       --add-flags $out/share/proton-pass/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
   '';
