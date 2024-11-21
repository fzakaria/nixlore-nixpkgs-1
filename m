From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesnook: add wayland support
Date: Thu, 21 Nov 2024 19:35:51 +0000
Message-ID: <357970.patch.4a4ae35a62c9@nixpkgs.nixlore.dev>
In-Reply-To: <357970@nixpkgs.nixlore.dev>
References: <357970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357970/commits/4a4ae35a62c909f0f4f6673fdc80cb064af6c87b
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index e99f4553b925..02bced2cb352 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, appimageTools, fetchurl, _7zz }:
+{ lib, stdenv, appimageTools, fetchurl, makeWrapper, _7zz }:
 
 let
   pname = "notesnook";
@@ -44,11 +44,15 @@ let
   linux = appimageTools.wrapType2 rec {
     inherit pname version src meta;
 
+    nativeBuildInputs = [ makeWrapper ];
+
     profile = ''
       export LC_ALL=C.UTF-8
     '';
 
     extraInstallCommands = ''
+      wrapProgram $out/bin/notesnook \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
       install -Dm444 ${appimageContents}/notesnook.desktop -t $out/share/applications
       install -Dm444 ${appimageContents}/notesnook.png -t $out/share/pixmaps
       substituteInPlace $out/share/applications/notesnook.desktop \
