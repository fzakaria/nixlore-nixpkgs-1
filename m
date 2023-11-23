From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: init at 0.7.0
Date: Thu, 23 Nov 2023 08:14:46 +0000
Message-ID: <268980.c1823958475@nixpkgs.nixlore.dev>
In-Reply-To: <268980@nixpkgs.nixlore.dev>
References: <268980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268980#issuecomment-1823958475
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Satty already ships with a desktop item which only needs to be installed by the appropriate hook. The icon needs to be copied manually.

```diff
--- a/satty.nix
+++ b/satty.nix
@@ -10,6 +10,7 @@
 , libadwaita
 , pango
 , fetchpatch
+, copyDesktopItems
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-0GsbWd/gpKZm7nNXkuJhB02YKUj3XCrSfpRA9KBXydU=";
 
   nativeBuildInputs = [
+    copyDesktopItems
     pkg-config
     wrapGAppsHook4
   ];
@@ -48,6 +50,12 @@ rustPlatform.buildRustPackage rec {
     pango
   ];
 
+  postInstall = ''
+    install -Dt $out/share/icons/hicolor/scalable/apps/ assets/satty.svg
+  '';
+
+  desktopItems = [ "satty.desktop" ];
+
   meta = with lib; {
     description = "Satty - A Screenshot Annotation Tool inspired by Swappy and Flameshot";
     homepage = "https://github.com/gabm/Satty";
```
