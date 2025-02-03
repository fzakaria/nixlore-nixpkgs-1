From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vrcx: 2025-01-27T00.10-0ee8137 -> 2025.01.31
Date: Mon, 03 Feb 2025 10:41:21 +0000
Message-ID: <379068.patch.6c49e20fc017@nixpkgs.nixlore.dev>
In-Reply-To: <379068@nixpkgs.nixlore.dev>
References: <379068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379068/commits/6c49e20fc017e92602c25b7b40793cba0d6fcc65
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrcx/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index b55772ddc7f9..c850d25e382f 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "vrcx";
-  version = "2025-01-27T00.10-0ee8137";
+  version = "2025.01.31";
   src = fetchurl {
-    url = "https://github.com/Natsumi-sama/VRCX/releases/download/${version}/VRCX_${version}.AppImage";
-    hash = "sha256-kaQOME3jBLr7QJjc7rubNqFu3z+LmiP+UHe2EWYC7ek=";
+    hash = "sha256-hrAsy/yv8GW0mIDA5PJLUs4EYNufPiOplLlmb9pFwX4=";
+    url = "https://github.com/vrcx-team/VRCX/releases/download/v${version}/VRCX_20250131.AppImage";
   };
   appimageContents = appimageTools.extract {
     inherit pname src version;
@@ -19,12 +19,13 @@ appimageTools.wrapType2 rec {
   inherit pname version src;
   extraPkgs = pkgs: [ dotnet-runtime ];
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/vrcx.desktop $out/share/applications/vrcx.desktop
+    install -m 444 -D ${appimageContents}/vrcx.desktop \
+      $out/share/applications/vrcx.desktop
     install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/256x256/apps/vrcx.png \
       $out/share/icons/hicolor/256x256/apps/vrcx.png
+
     substituteInPlace $out/share/applications/vrcx.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-    # Fix icon path
     substituteInPlace $out/share/applications/vrcx.desktop \
       --replace-fail 'Icon=VRCX' "Icon=$out/share/icons/hicolor/256x256/apps/vrcx.png"
   '';
