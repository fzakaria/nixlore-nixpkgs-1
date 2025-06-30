From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Mon, 30 Jun 2025 17:25:52 +0000
Message-ID: <420888.c3020103521@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3020103521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first pass for branding via `nixos-icons`

```diff
diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 8b3303f34934..d8f7e36fef1b 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   imagemagick,
   source-code-pro,
+  nixos-icons,
   nix-update-script,
+  withNixBranding ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "m1n1";
@@ -21,13 +23,24 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
   ];
 
-  postConfigure = ''
-    patchShebangs --build font/makefont.sh
-    FONT_PATH=${source-code-pro}/share/fonts/opentype/SourceCodePro-Bold.otf
-    rm font/{SourceCodePro-Bold.ttf,font.bin,font_retina.bin}
-    ./font/makefont.sh 8 16 12 $FONT_PATH font/font.bin
-    ./font/makefont.sh 16 32 25 $FONT_PATH font/font_retina.bin
-  '';
+  postConfigure =
+    ''
+      patchShebangs --build font/makefont.sh
+      FONT_PATH=${source-code-pro}/share/fonts/opentype/SourceCodePro-Bold.otf
+      rm font/{SourceCodePro-Bold.ttf,font.bin,font_retina.bin}
+      ./font/makefont.sh 8 16 12 $FONT_PATH font/font.bin
+      ./font/makefont.sh 16 32 25 $FONT_PATH font/font_retina.bin
+    ''
+    + lib.optionalString withNixBranding ''
+      ln -fs ${nixos-icons}/share/icons/hicolor/256x256/apps/nix-snowflake.png \
+             bootlogo_256.png
+      ln -fs ${nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png \
+             bootlogo_128.png
+      ln -fs ${nixos-icons}/share/icons/hicolor/48x48/apps/nix-snowflake.png \
+             bootlogo_48.png
+      patchShebangs --build ./data/makelogo.sh
+      ./data/makelogo.sh
+    '';
 
   makeFlags = [
     "RELEASE=1"
```
