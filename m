From: "Biepa" <25102748+Biepa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anytype: 0.35.27 -> 0.37.0
Date: Sat, 23 Dec 2023 12:50:07 +0000
Message-ID: <276293.patch.504eea6f0426@nixpkgs.nixlore.dev>
In-Reply-To: <276293@nixpkgs.nixlore.dev>
References: <276293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276293/commits/504eea6f04260da08890df1363d276afb6c2a6ed
X-GitHub-Login: Biepa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/anytype/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
index 47cd388d2eb6..f3ecae2f5ebb 100644
--- a/pkgs/applications/misc/anytype/default.nix
+++ b/pkgs/applications/misc/anytype/default.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "anytype";
-  version = "0.35.27-beta";
+  version = "0.37.0";
   name = "Anytype-${version}";
   nameExecutable = pname;
   src = fetchurl {
     url = "https://github.com/anyproto/anytype-ts/releases/download/v${version}/${name}.AppImage";
     name = "Anytype-${version}.AppImage";
-    sha256 = "sha256-RSE+r8eELHT4NAl5mO2GQl/U5HNtzTKC+sKXHo2eHv0=";
+    sha256 = "sha256-Z46GTcJoaqvjVuxUP+OuxD32KM0NQISWMlv3uco5r6g=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
 in
@@ -26,7 +26,7 @@ appimageTools.wrapType2 {
     install -m 444 -D ${appimageContents}/anytype.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/anytype.desktop \
       --replace 'Exec=AppRun' 'Exec=${pname}'
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/anytype.png \
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/anytype.png \
       $out/share/icons/hicolor/512x512/apps/anytype.png
   '';
 
