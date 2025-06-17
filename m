From: "luigifab" <31816829+luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Create package.nix for awf-extended
Date: Tue, 17 Jun 2025 08:31:35 +0000
Message-ID: <417475.patch.40b58a2c4bed@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475/commits/40b58a2c4beda4cc13150af9651a162f7cbd43f7
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awf-extended/package.nix | 100 +++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/aw/awf-extended/package.nix

diff --git a/pkgs/by-name/aw/awf-extended/package.nix b/pkgs/by-name/aw/awf-extended/package.nix
new file mode 100644
index 000000000000..c5d67e7a6815
--- /dev/null
+++ b/pkgs/by-name/aw/awf-extended/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  replaceVars,
+  autoreconfHook,
+  gtk2,
+  gtk3,
+  gtk4,
+  libnotify,
+  pkg-config,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "awf-extended";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "luigifab";
+    repo = "awf-extended";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HZEsg3eEysPSkj3hj6KwcZTUI5FOzbOEYbu6RDdx9q4=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk2
+    gtk3
+    gtk4
+    libnotify
+  ];
+
+  patches = [
+    (replaceVars ./include-paths.patch {
+      gtk2 = gtk2.dev;
+      gtk3 = gtk3.dev;
+      gtk4 = gtk4.dev;
+      GTK2_SUFFIX = null;
+      GTK3_SUFFIX = null;
+      GTK4_SUFFIX = null;
+      GTK5_SUFFIX = null;
+    })
+  ];
+
+  configureFlags = [ "--disable-gtk5" ];
+
+  autoreconfPhase = ''
+    autoreconf -fi
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+
+    for gtk in "gtk2" "gtk3" "gtk4"; do
+
+        cp src/awf-$gtk $out/bin
+        install -Dpm 644 data/awf-$gtk.desktop $out/share/applications/awf-$gtk.desktop
+
+        cp -ar data/icons/ icons-$gtk/
+        for file in icons-$gtk/*/*/awf.png; do mv $file `dirname $file`/awf-$gtk.png; done
+        for file in icons-$gtk/*/*/awf.svg; do mv $file `dirname $file`/awf-$gtk.svg; done
+        install -dm 755 $out/share/icons/hicolor/
+        cp -a icons-$gtk/* $out/share/icons/hicolor/
+
+        install -Dpm 644 data/awf-$gtk.bash $out/share/bash-completion/completions/awf-$gtk
+        install -Dpm 644 data/awf-$gtk.1 $out/share/man/man1/awf-$gtk.1
+        install -Dpm 644 data/awf-$gtk.fr.1 $out/share/man/fr/man1/awf-$gtk.1
+
+        for file in src/po/*.po; do
+            code=`basename "$file" .po`
+            mkdir -p locale-$gtk/$code/LC_MESSAGES/
+            msgfmt src/po/$code.po -o locale-$gtk/$code/LC_MESSAGES/awf-$gtk.mo
+            install -Dpm 644 locale-$gtk/$code/LC_MESSAGES/awf-$gtk.mo $out/share/locale/$code/LC_MESSAGES/awf-$gtk.mo
+        done
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Theme preview application for GTK";
+    longDescription = ''
+      A widget factory is a theme preview application for GTK. It displays the
+      various widget types provided by GTK in a single window allowing to see
+      the visual effect of the applied theme.
+    '';
+    homepage = "https://github.com/luigifab/awf-extended";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ michalrus ];
+  };
+})
