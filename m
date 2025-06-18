From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Wed, 18 Jun 2025 16:22:57 +0000
Message-ID: <410234.c2984909475@nixpkgs.nixlore.dev>
In-Reply-To: <410234@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#issuecomment-2984909475
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know if that means you don't like the solution or you didn't read it. Anyway the patch is here:

```patch
diff --git a/pkgs/by-name/g-/g-golf-adw-1-examples/package.nix b/pkgs/by-name/g-/g-golf-adw-1-examples/package.nix
deleted file mode 100644
index 77c90a6e4c07..000000000000
--- a/pkgs/by-name/g-/g-golf-adw-1-examples/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  wrapGAppsHook4,
-  pkg-config,
-  guile,
-  guile-cairo,
-  glib,
-  gobject-introspection,
-  libadwaita,
-  callPackage,
-  g-golf,
-  texinfo,
-}:
-stdenv.mkDerivation (finalAttrs: {
-
-  inherit (g-golf) version src;
-
-  pname = "g-golf-adw-1-examples";
-
-  nativeBuildInputs = [
-    pkg-config
-    texinfo
-    makeWrapper
-    wrapGAppsHook4
-    glib
-  ];
-
-  buildInputs = [
-    guile
-    g-golf
-    guile-cairo
-    gobject-introspection
-    libadwaita
-  ];
-
-  sourceRoot = "g-golf-${finalAttrs.version}/examples/adw-1/demo";
-
-  postBuild = ''
-    glib-compile-resources --target g-resources g-resources.xml
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/doc/g-golf/examples
-    cp -rf .. $out/share/doc/g-golf/examples/
-
-    find $out/share -type f -executable | while read file; do
-      name=g-golf-adw-1-$(basename $file)
-      makeWrapper $file $out/bin/$name \
-        --chdir $(dirname $file) \
-        --prefix PATH : "${guile}/bin" \
-        --prefix GUILE_LOAD_PATH : "$GUILE_LOAD_PATH" \
-        --prefix GUILE_LOAD_COMPILED_PATH : "$GUILE_LOAD_COMPILED_PATH" \
-        --prefix LD_LIBRARY_PATH : "${g-golf}/lib:${guile-cairo}/lib" \
-        --set GUILE_AUTO_COMPILE 0
-    done
-  '';
-
-  meta = {
-    description = "G-Golf adwaita-1 examples";
-    homepage = "https://www.gnu.org/software/g-golf/";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ mobid ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix b/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix
index f926933eebdb..bf6968a91180 100644
--- a/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix
+++ b/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix
@@ -1,7 +1,6 @@
 {
-  stdenv,
   lib,
-  fetchurl,
+  stdenv,
   makeWrapper,
   wrapGAppsHook4,
   pkg-config,
@@ -12,15 +11,20 @@
   gtk4,
   which,
   adwaita-icon-theme,
-  callPackage,
+  libadwaita,
   g-golf,
   texinfo,
+  g-golf-adw-1-examples,
+  useLibadwaita ? false,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
 
   inherit (g-golf) version src;
 
-  pname = "g-golf-gtk-4-examples";
+  pname = "g-golf-${finalAttrs.variant}-examples";
+
+  variant = if useLibadwaita then "adw-1" else "gtk-4";
 
   nativeBuildInputs = [
     pkg-config
@@ -38,16 +42,18 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
     gtk4
     adwaita-icon-theme
-  ];
+  ] ++ lib.optionals useLibadwaita [ libadwaita ];
 
-  sourceRoot = "g-golf-${finalAttrs.version}/examples/gtk-4/demos";
+  sourceRoot = "g-golf-${finalAttrs.version}/examples/${finalAttrs.variant}/demos";
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/doc/g-golf/examples
     cp -rf .. $out/share/doc/g-golf/examples/
 
     find $out/share -type f -executable | while read file; do
-      name=g-golf-gtk-4-$(basename $file)
+      name=g-golf-${finalAttrs.variant}-$(basename $file)
       makeWrapper $file $out/bin/$name \
         --chdir $(dirname $file) \
         --prefix PATH : "${guile}/bin" \
@@ -56,10 +62,14 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix LD_LIBRARY_PATH : "${g-golf}/lib:${guile-cairo}/lib" \
         --set GUILE_AUTO_COMPILE 0
     done
+
+    runHook postInstall
   '';
 
+  passthru.tests = { inherit g-golf-adw-1-examples; };
+
   meta = {
-    description = "G-Golf gtk-4 examples";
+    description = "G-Golf ${finalAttrs.variant} examples";
     homepage = "https://www.gnu.org/software/g-golf/";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ mobid ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d196b6c1f469..34385faed8fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3028,6 +3028,10 @@ with pkgs;
 
   uniscribe = callPackage ../tools/text/uniscribe { };
 
+  g-golf-adw-1-examples = callPackage ../by-name/g-/g-golf-gtk-4-examples/package.nix {
+    useLibadwaita = true;
+  };
+
   gandi-cli = python3Packages.callPackage ../tools/networking/gandi-cli { };
 
   gaphor = python3Packages.callPackage ../tools/misc/gaphor { };
```
