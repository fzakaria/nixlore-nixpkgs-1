From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-multiple-choice: add missing runtime dependencies
Date: Mon, 10 Feb 2025 11:59:17 +0000
Message-ID: <380878.patch.448c6d24b9ee@nixpkgs.nixlore.dev>
In-Reply-To: <380878@nixpkgs.nixlore.dev>
References: <380878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380878/commits/448c6d24b9eeb5e98672b4667215d26febda0438
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetCUPS and ghostscript are needed for the printing support.
netpbm (more specifically ppmtoxpm) is needed for layout visualization.
---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index b6cc032bb152..96b2d658123e 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -7,6 +7,7 @@
   wrapGAppsHook3,
   cairo,
   dblatex,
+  ghostscript,
   gnumake,
   gobject-introspection,
   graphicsmagick,
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: rec {
         GlibObjectIntrospection
         Gtk3
         LocaleGettext
+        NetCUPS
         OpenOfficeOODoc
         PerlMagick
         TextCSV
@@ -93,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       ]
     }:"$out/share/perl5 \
     --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
-    --prefix PATH : "$out/bin" \
+    --prefix PATH : "$out/bin:${ghostscript}/bin:${netpbm}/bin" \
     --set TEXINPUTS ":.:$out/tex/latex"
   '';
 
