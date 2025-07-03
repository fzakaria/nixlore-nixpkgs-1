From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Thu, 03 Jul 2025 18:43:11 +0000
Message-ID: <420888.c3033217970@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3033217970
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so what nixos-apple-silicon does it just that it expects a path to a 256x256 png image and then uses imagemagick to resize it to the appropriate dimensions.

Maybe this method would be better (the phase this is done in is still tentative and I'm wondering whether `postPatch` would be a good fit)

```diff
diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 8b3303f34934..29947570f3ea 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -5,6 +5,9 @@
   imagemagick,
   source-code-pro,
   nix-update-script,
+  nixos-icons,
+  customLogo ? nixos-icons,
+  withCustomBranding ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "m1n1";
@@ -21,13 +24,31 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
   ];
 
-  postConfigure = ''
-    patchShebangs --build font/makefont.sh
-    FONT_PATH=${source-code-pro}/share/fonts/opentype/SourceCodePro-Bold.otf
-    rm font/{SourceCodePro-Bold.ttf,font.bin,font_retina.bin}
-    ./font/makefont.sh 8 16 12 $FONT_PATH font/font.bin
-    ./font/makefont.sh 16 32 25 $FONT_PATH font/font_retina.bin
-  '';
+  # If a custom logo is desired, all three attributes must be overridden.
+  env = {
+    IMG256 = "${customLogo}/share/icons/hicolor/256x256/apps/nix-snowflake.png";
+    IMG128 = "${customLogo}/share/icons/hicolor/128x128/apps/nix-snowflake.png";
+    IMG48 = "${customLogo}/share/icons/hicolor/48x48/apps/nix-snowflake.png";
+  };
+
+  preConfigure =
+    ''
+      patchShebangs --build font/makefont.sh
+      FONT_PATH=${source-code-pro}/share/fonts/opentype/SourceCodePro-Bold.otf
+      rm font/{SourceCodePro-Bold.ttf,font.bin,font_retina.bin}
+      ./font/makefont.sh 8 16 12 $FONT_PATH font/font.bin
+      ./font/makefont.sh 16 32 25 $FONT_PATH font/font_retina.bin
+    ''
+    + lib.optionalString withCustomBranding ''
+      ln -fs ${finalAttrs.env.IMG256} \
+             bootlogo_256.png
+      ln -fs ${finalAttrs.env.IMG128} \
+             bootlogo_128.png
+      ln -fs ${finalAttrs.env.IMG48} \
+             bootlogo_48.png
+      patchShebangs --build ./data/makelogo.sh
+      ./data/makelogo.sh
+    '';
 
   makeFlags = [
     "RELEASE=1"
```
