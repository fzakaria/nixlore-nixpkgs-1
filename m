From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Tue, 04 Mar 2025 07:39:00 +0000
Message-ID: <386857.c2696495275@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2696495275
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds the correctly formatted desktop file into the correct location
```patch
From d6bb4e6ca40fe6688e2e4fea3b0d5f3f38ebf40f Mon Sep 17 00:00:00 2001
From: Mistyttm <contact@mistyttm.dev>
Date: Tue, 4 Mar 2025 17:32:42 +1000
Subject: [PATCH] Add desktop file

---
 pkgs/by-name/bs/bs-manager/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
index 17241af94453..e555847c040e 100644
--- a/pkgs/by-name/bs/bs-manager/package.nix
+++ b/pkgs/by-name/bs/bs-manager/package.nix
@@ -5,20 +5,21 @@
   fetchNpmDeps,
   lib,
   makeWrapper,
   nix-update-script,
   openssl,
   stdenv,
   buildNpmPackage,
   npmHooks,
   nodejs,
   zlib,
+  makeDesktopItem,
 }:
 
 buildNpmPackage rec {
   pname = "bs-manager";
   version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "Zagrios";
     repo = "bs-manager";
     tag = "v${version}";
@@ -98,20 +99,38 @@ buildNpmPackage rec {
     # seems like npm included both the gnu and musl prebuilt binaries for some reason
     # we remove the musl one so that autoPatchelfHook doesn't complain
     rm $out/share/bs-manager/resources/app.asar.unpacked/node_modules/query-process-linux-*-musl/query-process.linux-*-musl.node
 
     makeWrapper ${lib.getExe electron} $out/bin/bs-manager \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --add-flags $out/share/bs-manager/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --inherit-argv0
 
+    mkdir -p $out/share/applications
+    cp -r ${makeDesktopItem {
+      desktopName = "BSManager";
+      name = "BSManager";
+      exec = "bs-manager";
+      terminal = false;
+      type = "Application";
+      icon = "bs-manager";
+      mimeTypes = [
+        "x-scheme-handler/bsmanager"
+        "x-scheme-handler/beatsaver"
+        "x-scheme-handler/bsplaylist"
+        "x-scheme-handler/modelsaber"
+        "x-scheme-handler/web+bsmap"
+      ];
+      categories = [ "Utility" "Game" ];
+    }}/share/applications/*.desktop $out/share/applications/
+
     runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { };
 
   passthru.extraNodeModules = stdenv.mkDerivation rec {
     name = "bs-manager-${version}-extra-node-modules";
 
     inherit src;
     sourceRoot = "${src.name}/release/app";
-- 
2.48.1

```
I have also double checked all the functionality and everything is working exactly the same way as it used to. Thank you so much for figuring this out, I felt like a sitting duck on this one @~@
