From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] solfege: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:25 +0000
Message-ID: <342625.patch.91beb4b016d6@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/91beb4b016d6b680248118ae6f7d58b27ea03bed
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solfege/css.patch        | 33 ++++++++
 pkgs/by-name/so/solfege/menubar.patch    |  7 ++
 pkgs/by-name/so/solfege/package.nix      | 98 ++++++++++++++++++++++++
 pkgs/by-name/so/solfege/texinfo.patch    | 20 +++++
 pkgs/by-name/so/solfege/webbrowser.patch |  8 ++
 pkgs/misc/solfege/css.patch              | 33 --------
 pkgs/misc/solfege/default.nix            | 74 ------------------
 pkgs/misc/solfege/menubar.patch          |  7 --
 pkgs/misc/solfege/texinfo.patch          | 20 -----
 pkgs/misc/solfege/webbrowser.patch       |  8 --
 pkgs/top-level/all-packages.nix          |  2 -
 11 files changed, 166 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/by-name/so/solfege/css.patch
 create mode 100644 pkgs/by-name/so/solfege/menubar.patch
 create mode 100644 pkgs/by-name/so/solfege/package.nix
 create mode 100644 pkgs/by-name/so/solfege/texinfo.patch
 create mode 100644 pkgs/by-name/so/solfege/webbrowser.patch
 delete mode 100644 pkgs/misc/solfege/css.patch
 delete mode 100644 pkgs/misc/solfege/default.nix
 delete mode 100644 pkgs/misc/solfege/menubar.patch
 delete mode 100644 pkgs/misc/solfege/texinfo.patch
 delete mode 100644 pkgs/misc/solfege/webbrowser.patch

diff --git a/pkgs/by-name/so/solfege/css.patch b/pkgs/by-name/so/solfege/css.patch
new file mode 100644
index 000000000000..40273df0132b
--- /dev/null
+++ b/pkgs/by-name/so/solfege/css.patch
@@ -0,0 +1,33 @@
+Fix theme parsing errors: https://savannah.gnu.org/bugs/index.php?53107
+
+--- a/solfege.css
++++ b/solfege.css
+@@ -7,19 +7,19 @@
+-#ProgressionNameLabel, #Feedback { font: "Sans 18" }
+-#ProgressionLabelNumber { font: "Sans 12" }
+-#BoldText { font: Bold }
++#ProgressionNameLabel, #Feedback { font: 18px Sans }
++#ProgressionLabelNumber { font: 12px Sans }
++#BoldText { font: 12px Sans Bold }
+ 
+-#StatisticsH1, #Heading1 { font: Sans 18 }
+-#StatisticsH2, #Heading2 { font: Sans 14 }
++#StatisticsH1, #Heading1 { font: 18px Sans }
++#StatisticsH2, #Heading2 { font: 14px Sans }
+ 
+-#BpmInactiveLabel { font: Sans 12 }
+-#BpmActiveLabel { font: Sans Bold 12 }
++#BpmInactiveLabel { font: 12px Sans }
++#BpmActiveLabel { font: 12px Sans Bold }
+ 
+ #DIALOGWARNING2 { background: red; }
+ #DIALOGWARNING  { background: yellow; }
+ 
+ #DEBUGWARNING {
+   background: red;
+-  font: Sans Bold 24;
++  font: 24px Sans Bold;
+ }
+ 
+-#FlashBarLabel { font: Sans 16 }
++#FlashBarLabel { font: 16px Sans }
diff --git a/pkgs/by-name/so/solfege/menubar.patch b/pkgs/by-name/so/solfege/menubar.patch
new file mode 100644
index 000000000000..36d3944af61d
--- /dev/null
+++ b/pkgs/by-name/so/solfege/menubar.patch
@@ -0,0 +1,7 @@
+Fix https://savannah.gnu.org/bugs/index.php?53109
+
+--- a/solfege/mainwin.py
++++ b/solfege/mainwin.py
+@@ -270,1 +270,1 @@
+-        hdlbox = Gtk.HandleBox()
++        hdlbox = Gtk.HBox()
diff --git a/pkgs/by-name/so/solfege/package.nix b/pkgs/by-name/so/solfege/package.nix
new file mode 100644
index 000000000000..d3c8d113f75c
--- /dev/null
+++ b/pkgs/by-name/so/solfege/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  alsa-utils,
+  autoconf,
+  automake,
+  csound,
+  fetchurl,
+  gdk-pixbuf,
+  gettext,
+  gobject-introspection,
+  gtk3,
+  librsvg,
+  lilypond,
+  mpg123,
+  pkg-config,
+  python3Packages,
+  texinfo,
+  timidity,
+  txt2man,
+  vorbis-tools,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "solfege";
+  version = "3.23.4";
+  format = "other";
+
+  src = fetchurl {
+    url = "https://alpha.gnu.org/gnu/solfege/solfege-${version}.tar.gz";
+    hash = "sha256-t6JJxgGk5hpN76o9snxtM07tkYnwpQ808M/8Ttw+gWk=";
+  };
+
+  patches = [
+    ./css.patch
+    ./menubar.patch
+    ./texinfo.patch
+    ./webbrowser.patch
+  ];
+
+  preConfigure = ''
+    aclocal
+    autoconf
+  '';
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    gdk-pixbuf
+    gettext
+    gobject-introspection
+    pkg-config
+    texinfo
+    txt2man
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    librsvg
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pycairo
+    pygobject3
+  ];
+
+  preBuild = ''
+    sed -i -e 's|wav_player=.*|wav_player=${alsa-utils}/bin/aplay|' \
+           -e 's|midi_player=.*|midi_player=${timidity}/bin/timidity|' \
+           -e 's|mp3_player=.*|mp3_player=${mpg123}/bin/mpg123|' \
+           -e 's|ogg_player=.*|ogg_player=${vorbis-tools}/bin/ogg123|' \
+           -e 's|csound=.*|csound=${csound}/bin/csound|' \
+           -e 's|lilypond-book=.*|lilypond-book=${lilypond}/bin/lilypond-book|' \
+           default.config
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Ear training program";
+    homepage = "https://www.gnu.org/software/solfege/";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      bjornfor
+      orivej
+      anthonyroussel
+    ];
+    mainProgram = "solfege";
+  };
+}
diff --git a/pkgs/by-name/so/solfege/texinfo.patch b/pkgs/by-name/so/solfege/texinfo.patch
new file mode 100644
index 000000000000..d681b3e901bd
--- /dev/null
+++ b/pkgs/by-name/so/solfege/texinfo.patch
@@ -0,0 +1,20 @@
+Fix build with texinfo 6.7. Otherwise
+
+    makeinfo -I topdocs --no-split --no-headers --output AUTHORS topdocs/AUTHORS.texi
+
+fails with
+
+    utf8 "\xC1" does not map to Unicode at /nix/store/...-texinfo-6.7/share/texinfo/Texinfo/ParserNonXS.pm line 1796, <FH> line 38.
+
+--- a/topdocs/AUTHORS.texi
++++ b/topdocs/AUTHORS.texi
+@@ -1,2 +1,3 @@
+ \input texinfo
++@documentencoding ISO-8859-1
+ @setfilename AUTHORS.info
+--- a/topdocs/README.texi
++++ b/topdocs/README.texi
+@@ -1,2 +1,3 @@
+ \input texinfo
++@documentencoding ISO-8859-1
+ @setfilename README.info
diff --git a/pkgs/by-name/so/solfege/webbrowser.patch b/pkgs/by-name/so/solfege/webbrowser.patch
new file mode 100644
index 000000000000..2c9b77d0b8eb
--- /dev/null
+++ b/pkgs/by-name/so/solfege/webbrowser.patch
@@ -0,0 +1,8 @@
+Fix startup.
+
+--- a/solfege/mainwin.py
++++ b/solfege/mainwin.py
+@@ -27,2 +27,3 @@ import textwrap
+ try:
++    webbrowser.register_standard_browsers()
+     i = webbrowser._tryorder.index("x-www-browser")
diff --git a/pkgs/misc/solfege/css.patch b/pkgs/misc/solfege/css.patch
deleted file mode 100644
index 40273df0132b..000000000000
--- a/pkgs/misc/solfege/css.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-Fix theme parsing errors: https://savannah.gnu.org/bugs/index.php?53107
-
---- a/solfege.css
-+++ b/solfege.css
-@@ -7,19 +7,19 @@
--#ProgressionNameLabel, #Feedback { font: "Sans 18" }
--#ProgressionLabelNumber { font: "Sans 12" }
--#BoldText { font: Bold }
-+#ProgressionNameLabel, #Feedback { font: 18px Sans }
-+#ProgressionLabelNumber { font: 12px Sans }
-+#BoldText { font: 12px Sans Bold }
- 
--#StatisticsH1, #Heading1 { font: Sans 18 }
--#StatisticsH2, #Heading2 { font: Sans 14 }
-+#StatisticsH1, #Heading1 { font: 18px Sans }
-+#StatisticsH2, #Heading2 { font: 14px Sans }
- 
--#BpmInactiveLabel { font: Sans 12 }
--#BpmActiveLabel { font: Sans Bold 12 }
-+#BpmInactiveLabel { font: 12px Sans }
-+#BpmActiveLabel { font: 12px Sans Bold }
- 
- #DIALOGWARNING2 { background: red; }
- #DIALOGWARNING  { background: yellow; }
- 
- #DEBUGWARNING {
-   background: red;
--  font: Sans Bold 24;
-+  font: 24px Sans Bold;
- }
- 
--#FlashBarLabel { font: Sans 16 }
-+#FlashBarLabel { font: 16px Sans }
diff --git a/pkgs/misc/solfege/default.nix b/pkgs/misc/solfege/default.nix
deleted file mode 100644
index 09964fd58bcc..000000000000
--- a/pkgs/misc/solfege/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ lib, fetchurl, gettext, pkg-config, texinfo, wrapGAppsHook3
-, buildPythonApplication, pycairo, pygobject3
-, gdk-pixbuf, gobject-introspection, gtk3, librsvg
-, alsa-utils, timidity, mpg123, vorbis-tools, csound, lilypond
-, automake, autoconf, txt2man
-}:
-
-buildPythonApplication rec {
-  pname = "solfege";
-  version = "3.23.4";
-
-  src = fetchurl {
-    url = "https://alpha.gnu.org/gnu/solfege/solfege-${version}.tar.gz";
-    sha256 = "0sc17vf4xz6gy0s0z9ghi68yskikdmyb4gdaxx6imrm40734k8mp";
-  };
-
-  patches = [
-    ./css.patch
-    ./menubar.patch
-    ./texinfo.patch
-    ./webbrowser.patch
-  ];
-
-  preConfigure = ''
-    aclocal
-    autoconf
-  '';
-
-  nativeBuildInputs = [
-    automake
-    autoconf
-    gdk-pixbuf
-    gettext
-    pkg-config
-    texinfo
-    txt2man
-
-    gobject-introspection
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    librsvg
-  ];
-
-  propagatedBuildInputs = [
-    pycairo
-    pygobject3
-  ];
-
-  preBuild = ''
-    sed -i -e 's|wav_player=.*|wav_player=${alsa-utils}/bin/aplay|' \
-           -e 's|midi_player=.*|midi_player=${timidity}/bin/timidity|' \
-           -e 's|mp3_player=.*|mp3_player=${mpg123}/bin/mpg123|' \
-           -e 's|ogg_player=.*|ogg_player=${vorbis-tools}/bin/ogg123|' \
-           -e 's|csound=.*|csound=${csound}/bin/csound|' \
-           -e 's|lilypond-book=.*|lilypond-book=${lilypond}/bin/lilypond-book|' \
-           default.config
-  '';
-
-  format = "other";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Ear training program";
-    homepage = "https://www.gnu.org/software/solfege/";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ bjornfor orivej anthonyroussel ];
-    mainProgram = "solfege";
-  };
-}
diff --git a/pkgs/misc/solfege/menubar.patch b/pkgs/misc/solfege/menubar.patch
deleted file mode 100644
index 36d3944af61d..000000000000
--- a/pkgs/misc/solfege/menubar.patch
+++ /dev/null
@@ -1,7 +0,0 @@
-Fix https://savannah.gnu.org/bugs/index.php?53109
-
---- a/solfege/mainwin.py
-+++ b/solfege/mainwin.py
-@@ -270,1 +270,1 @@
--        hdlbox = Gtk.HandleBox()
-+        hdlbox = Gtk.HBox()
diff --git a/pkgs/misc/solfege/texinfo.patch b/pkgs/misc/solfege/texinfo.patch
deleted file mode 100644
index d681b3e901bd..000000000000
--- a/pkgs/misc/solfege/texinfo.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-Fix build with texinfo 6.7. Otherwise
-
-    makeinfo -I topdocs --no-split --no-headers --output AUTHORS topdocs/AUTHORS.texi
-
-fails with
-
-    utf8 "\xC1" does not map to Unicode at /nix/store/...-texinfo-6.7/share/texinfo/Texinfo/ParserNonXS.pm line 1796, <FH> line 38.
-
---- a/topdocs/AUTHORS.texi
-+++ b/topdocs/AUTHORS.texi
-@@ -1,2 +1,3 @@
- \input texinfo
-+@documentencoding ISO-8859-1
- @setfilename AUTHORS.info
---- a/topdocs/README.texi
-+++ b/topdocs/README.texi
-@@ -1,2 +1,3 @@
- \input texinfo
-+@documentencoding ISO-8859-1
- @setfilename README.info
diff --git a/pkgs/misc/solfege/webbrowser.patch b/pkgs/misc/solfege/webbrowser.patch
deleted file mode 100644
index 2c9b77d0b8eb..000000000000
--- a/pkgs/misc/solfege/webbrowser.patch
+++ /dev/null
@@ -1,8 +0,0 @@
-Fix startup.
-
---- a/solfege/mainwin.py
-+++ b/solfege/mainwin.py
-@@ -27,2 +27,3 @@ import textwrap
- try:
-+    webbrowser.register_standard_browsers()
-     i = webbrowser._tryorder.index("x-www-browser")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b743ce995bf7..3ce3bd6b76d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38066,8 +38066,6 @@ with pkgs;
 
   nvd = callPackage ../tools/package-management/nvd { };
 
-  solfege = python3Packages.callPackage ../misc/solfege { };
-
   disnix = callPackage ../tools/package-management/disnix { };
 
   dysnomia = callPackage ../tools/package-management/disnix/dysnomia (config.disnix or {
