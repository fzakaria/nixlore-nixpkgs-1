From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Wed, 18 Jun 2025 20:55:34 +0000
Message-ID: <417475.r2940534055@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#pullrequestreview-2940534055
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Might not be entirely clear what I meant, but the following is the entire diff to get this package working.
```patch
diff --git a/pkgs/by-name/aw/awf/include-paths.patch b/pkgs/by-name/aw/awf/include-paths.patch
new file mode 100644
index 0000000000..2891caa930
--- /dev/null
+++ b/pkgs/by-name/aw/awf/include-paths.patch
@@ -0,0 +1,38 @@
+diff --git a/src/Makefile.am b/src/Makefile.am
+index 86b4032b7d..ef6ca3307f 100644
+--- a/src/Makefile.am
++++ b/src/Makefile.am
+@@ -3,27 +3,27 @@
+ if GTK5
+ bin_PROGRAMS += awf-gtk@GTK5_SUFFIX@
+ awf_gtk@GTK5_SUFFIX@_SOURCES = awf-gtk5.c
+-awf_gtk@GTK5_SUFFIX@_CPPFLAGS = $(GTK5_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-4.0/unix-print
++awf_gtk@GTK5_SUFFIX@_CPPFLAGS = $(GTK5_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk4@/include/gtk-4.0/unix-print
+ awf_gtk@GTK5_SUFFIX@_LDADD = $(GTK5_LIBS) $(LIBNOTIFY_LIBS)
+ endif
+ 
+ if GTK4
+ bin_PROGRAMS += awf-gtk@GTK4_SUFFIX@
+ awf_gtk@GTK4_SUFFIX@_SOURCES = awf-gtk4.c
+-awf_gtk@GTK4_SUFFIX@_CPPFLAGS = $(GTK4_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-4.0/unix-print
++awf_gtk@GTK4_SUFFIX@_CPPFLAGS = $(GTK4_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk4@/include/gtk-4.0/unix-print
+ awf_gtk@GTK4_SUFFIX@_LDADD = $(GTK4_LIBS) $(LIBNOTIFY_LIBS)
+ endif
+ 
+ if GTK3
+ bin_PROGRAMS += awf-gtk@GTK3_SUFFIX@
+ awf_gtk@GTK3_SUFFIX@_SOURCES = awf-gtk3.c
+-awf_gtk@GTK3_SUFFIX@_CPPFLAGS = $(GTK3_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-3.0/unix-print
++awf_gtk@GTK3_SUFFIX@_CPPFLAGS = $(GTK3_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk3@/include/gtk-3.0/unix-print
+ awf_gtk@GTK3_SUFFIX@_LDADD = $(GTK3_LIBS) $(LIBNOTIFY_LIBS)
+ endif
+ 
+ if GTK2
+ bin_PROGRAMS += awf-gtk@GTK2_SUFFIX@
+ awf_gtk@GTK2_SUFFIX@_SOURCES = awf-gtk2.c
+-awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-unix-print-2.0
++awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk2@/include/gtk-unix-print-2.0
+ awf_gtk@GTK2_SUFFIX@_LDADD = $(GTK2_LIBS) $(LIBNOTIFY_LIBS)
+-endif
+\ No newline at end of file
++endif
diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
index cde80ca948..b1bfba3c68 100644
--- a/pkgs/by-name/aw/awf/package.nix
+++ b/pkgs/by-name/aw/awf/package.nix
@@ -2,25 +2,25 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  replaceVars,
   autoreconfHook,
   gtk2,
   gtk3,
   gtk4,
   libnotify,
-  hicolor-icon-theme,
   pkg-config,
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "awf";
   version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "luigifab";
     repo = "awf-extended";
-    tag = "v${version}";
-    sha256 = "60e71e05a6620b54debc0a148ddbf911fc314b1e0cf6c9cf159a104bfca57bb6";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HZEsg3eEysPSkj3hj6KwcZTUI5FOzbOEYbu6RDdx9q4=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +33,19 @@
     gtk2
     gtk3
     gtk4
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
   ];
 
   configureFlags = [ "--disable-gtk5" ];
@@ -44,25 +57,28 @@
   installPhase = ''
     runHook preInstall
 
+    mkdir -p $out/bin
+
     for gtk in "gtk2" "gtk3" "gtk4"; do
+        cp src/awf-$gtk $out/bin
 
-        install -Dpm 644 data/awf-$$gtk.desktop $out/share/applications/awf-$$gtk.desktop
+        install -Dpm 644 data/awf-$gtk.desktop $out/share/applications/awf-$gtk.desktop
 
-        cp -ar data/icons/ icons-$$gtk/
-        for file in icons-$$gtk/*/*/awf.png; do mv $$file `dirname $$file`/awf-$$gtk.png; done
-        for file in icons-$$gtk/*/*/awf.svg; do mv $$file `dirname $$file`/awf-$$gtk.svg; done
+        cp -ar data/icons/ icons-$gtk/
+        for file in icons-$gtk/*/*/awf.png; do mv $file `dirname $file`/awf-$gtk.png; done
+        for file in icons-$gtk/*/*/awf.svg; do mv $file `dirname $file`/awf-$gtk.svg; done
         install -dm 755 $out/share/icons/hicolor/
-        cp -a icons-$$gtk/* $out/share/icons/hicolor/
+        cp -a icons-$gtk/* $out/share/icons/hicolor/
 
-        install -Dpm 644 data/awf-$$gtk.bash $out/share/bash-completion/completions/awf-$$gtk
-        install -Dpm 644 data/awf-$$gtk.1 $out/share/man/man1/awf-$$gtk.1
-        install -Dpm 644 data/awf-$$gtk.fr.1 $out/share/man/fr/man1/awf-$$gtk.1
+        install -Dpm 644 data/awf-$gtk.bash $out/share/bash-completion/completions/awf-$gtk
+        install -Dpm 644 data/awf-$gtk.1 $out/share/man/man1/awf-$gtk.1
+        install -Dpm 644 data/awf-$gtk.fr.1 $out/share/man/fr/man1/awf-$gtk.1
 
         for file in src/po/*.po; do
-            code=`basename "$$file" .po`
-            mkdir -p locale-$$gtk/$$code/LC_MESSAGES/
-            msgfmt src/po/$$code.po -o locale-$$gtk/$$code/LC_MESSAGES/awf-$$gtk.mo
-            install -Dpm 644 locale-$$gtk/$$code/LC_MESSAGES/awf-$$gtk.mo $out/share/locale/$$code/LC_MESSAGES/awf-$$gtk.mo
+            code=`basename "$file" .po`
+            mkdir -p locale-$gtk/$code/LC_MESSAGES/
+            msgfmt src/po/$code.po -o locale-$gtk/$code/LC_MESSAGES/awf-$gtk.mo
+            install -Dpm 644 locale-$gtk/$code/LC_MESSAGES/awf-$gtk.mo $out/share/locale/$code/LC_MESSAGES/awf-$gtk.mo
         done
     done
 
@@ -71,7 +87,7 @@
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Theme preview application for GTK";
     longDescription = ''
       A widget factory is a theme preview application for GTK. It displays the
@@ -79,8 +95,8 @@
       the visual effect of the applied theme.
     '';
     homepage = "https://github.com/luigifab/awf-extended";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ michalrus ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ michalrus ];
   };
-}
+})
```
