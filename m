From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] fixup! wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:30 +0000
Message-ID: <302040.patch.5d2d2eca4d22@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/5d2d2eca4d2282034832f3dc1e31f436c8003ae3
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wps-fonts/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
index f0fedf812e40..828f83a57ec1 100644
--- a/pkgs/by-name/wp/wps-fonts/package.nix
+++ b/pkgs/by-name/wp/wps-fonts/package.nix
@@ -16,11 +16,15 @@ stdenvNoCC.mkDerivation rec {
 
 
   installPhase = ''
+    runHook preInstall
+
     FONT_PATH="$out/share/fonts/ttf-wps-fonts"
     mkdir -p $FONT_PATH
     cp *.ttf $FONT_PATH
     cp *.TTF $FONT_PATH
     chmod 644 $FONT_PATH/*
+
+    runHook postInstall
   '';
 
   meta = {
