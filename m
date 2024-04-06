From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] fixup! wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:29 +0000
Message-ID: <302040.patch.57df45b6ba71@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/57df45b6ba7137e64fea2aa4bd94cbd7d23035c8
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wps-fonts/package.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
index bf4359f443a0..f0fedf812e40 100644
--- a/pkgs/by-name/wp/wps-fonts/package.nix
+++ b/pkgs/by-name/wp/wps-fonts/package.nix
@@ -17,21 +17,10 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     FONT_PATH="$out/share/fonts/ttf-wps-fonts"
-    echo -e "\nFonts will be installed in: "$FONT_PATH
-
-    if [ ! -d "$FONT_PATH" ]; then
-      echo "Creating Font Directory..."
-      mkdir -p $FONT_PATH
-    fi
-
-    echo "Installing Fonts..."
+    mkdir -p $FONT_PATH
     cp *.ttf $FONT_PATH
     cp *.TTF $FONT_PATH
-
-    echo "Fixing Permissions..."
     chmod 644 $FONT_PATH/*
-
-    echo "Installation Finished."
   '';
 
   meta = {
