From: "luigifab" <31816829+luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] awf: 1.4.0 -> 3.0.0
Date: Tue, 17 Jun 2025 08:31:29 +0000
Message-ID: <417475.patch.59658a5df737@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475/commits/59658a5df737e638efd087abaa9868252ddd90f8
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awf/package.nix | 66 +++++++++++++++++++++++++--------
 1 file changed, 50 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
index 9423dda218c6..37189e8866fa 100644
--- a/pkgs/by-name/aw/awf/package.nix
+++ b/pkgs/by-name/aw/awf/package.nix
@@ -5,19 +5,22 @@
   autoreconfHook,
   gtk2,
   gtk3,
+  gtk4,
+  libnotify,
+  hicolor-icon-theme,
   pkg-config,
-  wrapGAppsHook3,
+  wrapGAppsHook3
 }:
 
 stdenv.mkDerivation rec {
   pname = "awf";
-  version = "1.4.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
-    owner = "valr";
-    repo = "awf";
-    rev = "v${version}";
-    sha256 = "0jl2kxwpvf2n8974zzyp69mqhsbjnjcqm39y0jvijvjb1iy8iman";
+    owner = "luigifab";
+    repo = "awf-extended";
+    tag = "v${version}";
+    sha256 = "60e71e05a6620b54debc0a148ddbf911fc314b1e0cf6c9cf159a104bfca57bb6";
   };
 
   nativeBuildInputs = [
@@ -29,24 +32,55 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gtk2
     gtk3
+    gtk4
   ];
 
+  configureFlags = [ "--disable-gtk5" ];
+
   autoreconfPhase = ''
-    patchShebangs ./autogen.sh
-    ./autogen.sh
+    autoreconf -fi
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    for gtk in "gtk2" "gtk3" "gtk4"; do
+
+        install -Dpm 644 data/awf-$$gtk.desktop $out/share/applications/awf-$$gtk.desktop
+
+        cp -ar data/icons/ icons-$$gtk/
+        for file in icons-$$gtk/*/*/awf.png; do mv $$file `dirname $$file`/awf-$$gtk.png; done
+        for file in icons-$$gtk/*/*/awf.svg; do mv $$file `dirname $$file`/awf-$$gtk.svg; done
+        install -dm 755 $out/share/icons/hicolor/
+        cp -a icons-$$gtk/* $out/share/icons/hicolor/
+
+        install -Dpm 644 data/awf-$$gtk.bash $out/share/bash-completion/completions/awf-$$gtk
+        install -Dpm 644 data/awf-$$gtk.1 $out/share/man/man1/awf-$$gtk.1
+        install -Dpm 644 data/awf-$$gtk.fr.1 $out/share/man/fr/man1/awf-$$gtk.1
+
+        for file in src/po/*.po; do
+            code=`basename "$$file" .po`
+            mkdir -p locale-$$gtk/$$code/LC_MESSAGES/
+            msgfmt src/po/$$code.po -o locale-$$gtk/$$code/LC_MESSAGES/awf-$$gtk.mo
+            install -Dpm 644 locale-$$gtk/$$code/LC_MESSAGES/awf-$$gtk.mo $out/share/locale/$$code/LC_MESSAGES/awf-$$gtk.mo
+        done
+    done
+
+    rm -rf icons-gtk*/ locale-gtk*/
+
+    runHook postInstall
   '';
 
   meta = with lib; {
-    description = "Widget Factory";
+    description = "Theme preview application for GTK";
     longDescription = ''
-      A widget factory is a theme preview application for gtk2 and
-      gtk3. It displays the various widget types provided by gtk2/gtk3
-      in a single window allowing to see the visual effect of the
-      applied theme.
+      A widget factory is a theme preview application for GTK. It displays the
+      various widget types provided by GTK in a single window allowing to see
+      the visual effect of the applied theme.
     '';
-    homepage = "https://github.com/valr/awf";
-    license = licenses.gpl3;
+    homepage = "https://github.com/luigifab/awf-extended";
+    license = licenses.gpl3Plus;
     platforms = platforms.all;
-    maintainers = with maintainers; [ michalrus ];
+    maintainers = with maintainers; [ luigifab ];
   };
 }
