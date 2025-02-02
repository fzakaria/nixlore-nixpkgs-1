From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noto-fonts: install megamerge font
Date: Sun, 02 Feb 2025 16:12:22 +0000
Message-ID: <378863.patch.98e1c5d85d98@nixpkgs.nixlore.dev>
In-Reply-To: <378863@nixpkgs.nixlore.dev>
References: <378863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378863/commits/98e1c5d85d988e27a26f8068054c0b457f2bb979
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index 8ff3dd10788b..9c21fd58744d 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -29,6 +29,11 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-IXQmHBG7yvngifLTVLwkL+10lfqofgERtNmgZSvgrt8=";
   };
 
+  outputs = [
+    "out"
+    "megamerge" # Experimental fonts created by mergeing regular notofonts
+  ];
+
   _variants = map (variant: builtins.replaceStrings [ " " ] [ "" ] variant) variants;
 
   installPhase =
@@ -39,6 +44,8 @@ stdenvNoCC.mkDerivation rec {
       #
       # We have a mix of otf and ttf fonts
       local out_font=$out/share/fonts/noto
+
+      install -m444 -Dt $megamerge/share/fonts/truetype/ megamerge/*.ttf
     ''
     + (
       if _variants == [ ] then
