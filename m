From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 29 Jun 2025 05:46:12 +0000
Message-ID: <420888.c3016328718@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3016328718
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking about just simplifying down the builder code as much as possible and be closer to what the fedora rpm has which are just the components needed for an asahi installation. 

```diff
diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index a174079462e0..b5b10ec0b7b8 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -7,15 +7,9 @@
   source-code-pro,
   imagemagick,
   nix-update-script,
-  withChainloading ? true,
+  withChainloading ? false,
 }:
 let
-  pyenv = python3.withPackages (
-    p: with p; [
-      construct
-      pyserial
-    ]
-  );
   stdenvOpts = {
     targetPlatform = {
       system = "aarch64-none-elf";
@@ -57,6 +51,14 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace font/makefont.sh \
       --replace-fail "convert" "magick"
     patchShebangs .
+
+    font=${source-code-pro}/share/fonts/opentype/SourceCodePro-Bold.otf
+
+    pushd font
+    rm SourceCodePro-Bold.ttf font.bin font_retina.bin
+    ./makefont.sh 8 16 12 $font font.bin
+    ./makefont.sh 16 32 25 $font font_retina.bin
+    popd
   '';
 
   cargoRoot = "rust";
@@ -65,7 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     [
       imagemagick
-      pyenv
+      (python3.withPackages (
+        p: with p; [
+          construct
+          pyserial
+        ]
+      ))
     ]
     ++ lib.optionals withChainloading [
       rustPackages.cargo
@@ -79,38 +86,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  # Replace embedded font with nixpkgs
-  preConfigure = ''
-    font=${source-code-pro}/share/fonts/opentype/SourceCodePro-Bold.otf
-
-    pushd font
-    rm SourceCodePro-Bold.ttf font.bin font_retina.bin
-    ./makefont.sh 8 16 12 $font font.bin
-    ./makefont.sh 16 32 25 $font font_retina.bin
-    popd
-  '';
-
   installPhase = ''
     runHook preInstall
 
     install -Dm644 udev/80-m1n1.rules -t $out/lib/udev/rules.d/
     install -Dm644 build/m1n1.{bin,macho} -t $out/lib/m1n1/
-
     find {proxyclient,tools} -type f -exec install -Dm755 "{}" "$out/libexec/m1n1/{}" \;
-
     install -Dm644 m1n1.conf.example $out/etc/m1n1.conf
-
-    GCC=${buildPackages.gcc}
-    BINUTILS=${buildPackages.binutils-unwrapped}
-
-    mkdir -p $out/libexec/m1n1/toolchain-bin/
-    ln -s $GCC/bin/gcc $out/libexec/m1n1/toolchain-bin/
-    ln -s $GCC/bin/ld $out/libexec/m1n1/toolchain-bin/
-    ln -s $BINUTILS/bin/objcopy $out/libexec/m1n1/toolchain-bin/
-    ln -s $BINUTILS/bin/objdump $out/libexec/m1n1/toolchain-bin/
-    ln -s $GCC/bin/nm $out/libexec/m1n1/toolchain-bin/
-
-    install -Dm644 {README.md,m1n1.conf.example} -t $out/share/m1n1/doc/
+    install -Dm644 README.md -t $out/share/m1n1/doc/
     find 3rdparty_licenses -type f -exec install -Dm644 "{}" -t $out/share/m1n1/licenses/ \;
 
     runHook postInstall

```
