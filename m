From: "luigifab" <31816829+luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Restore original awf
Date: Tue, 17 Jun 2025 08:31:37 +0000
Message-ID: <417475.patch.1f1b9885e7df@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475/commits/1f1b9885e7dff74b9779003254417fc7e25933d5
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awf/package.nix | 86 ++++++++-------------------------
 1 file changed, 19 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
index 5f6ea83ecf22..9423dda218c6 100644
--- a/pkgs/by-name/aw/awf/package.nix
+++ b/pkgs/by-name/aw/awf/package.nix
@@ -2,25 +2,22 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  replaceVars,
   autoreconfHook,
   gtk2,
   gtk3,
-  gtk4,
-  libnotify,
   pkg-config,
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation rec {
   pname = "awf";
-  version = "3.0.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
-    owner = "luigifab";
-    repo = "awf-extended";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HZEsg3eEysPSkj3hj6KwcZTUI5FOzbOEYbu6RDdx9q4=";
+    owner = "valr";
+    repo = "awf";
+    rev = "v${version}";
+    sha256 = "0jl2kxwpvf2n8974zzyp69mqhsbjnjcqm39y0jvijvjb1iy8iman";
   };
 
   nativeBuildInputs = [
@@ -32,69 +29,24 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk2
     gtk3
-    gtk4
-    libnotify
   ];
 
-  patches = [
-    (replaceVars ./include-paths.patch {
-      gtk2 = gtk2.dev;
-      gtk3 = gtk3.dev;
-      gtk4 = gtk4.dev;
-      GTK2_SUFFIX = null;
-      GTK3_SUFFIX = null;
-      GTK4_SUFFIX = null;
-      GTK5_SUFFIX = null;
-    })
-  ];
-
-  configureFlags = [ "--disable-gtk5" ];
-
   autoreconfPhase = ''
-    autoreconf -fi
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-
-    for gtk in "gtk2" "gtk3" "gtk4"; do
-
-        cp src/awf-$gtk $out/bin
-        install -Dpm 644 data/awf-$gtk.desktop $out/share/applications/awf-$gtk.desktop
-
-        cp -ar data/icons/ icons-$gtk/
-        for file in icons-$gtk/*/*/awf.png; do mv $file `dirname $file`/awf-$gtk.png; done
-        for file in icons-$gtk/*/*/awf.svg; do mv $file `dirname $file`/awf-$gtk.svg; done
-        install -dm 755 $out/share/icons/hicolor/
-        cp -a icons-$gtk/* $out/share/icons/hicolor/
-
-        install -Dpm 644 data/awf-$gtk.bash $out/share/bash-completion/completions/awf-$gtk
-        install -Dpm 644 data/awf-$gtk.1 $out/share/man/man1/awf-$gtk.1
-        install -Dpm 644 data/awf-$gtk.fr.1 $out/share/man/fr/man1/awf-$gtk.1
-
-        for file in src/po/*.po; do
-            code=`basename "$file" .po`
-            mkdir -p locale-$gtk/$code/LC_MESSAGES/
-            msgfmt src/po/$code.po -o locale-$gtk/$code/LC_MESSAGES/awf-$gtk.mo
-            install -Dpm 644 locale-$gtk/$code/LC_MESSAGES/awf-$gtk.mo $out/share/locale/$code/LC_MESSAGES/awf-$gtk.mo
-        done
-    done
-
-    runHook postInstall
+    patchShebangs ./autogen.sh
+    ./autogen.sh
   '';
 
-  meta = {
-    description = "Theme preview application for GTK";
+  meta = with lib; {
+    description = "Widget Factory";
     longDescription = ''
-      A widget factory is a theme preview application for GTK. It displays the
-      various widget types provided by GTK in a single window allowing to see
-      the visual effect of the applied theme.
+      A widget factory is a theme preview application for gtk2 and
+      gtk3. It displays the various widget types provided by gtk2/gtk3
+      in a single window allowing to see the visual effect of the
+      applied theme.
     '';
-    homepage = "https://github.com/luigifab/awf-extended";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ michalrus ];
+    homepage = "https://github.com/valr/awf";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ michalrus ];
   };
-})
+}
