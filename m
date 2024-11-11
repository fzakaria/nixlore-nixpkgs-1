From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xmlcopyeditor: move to pkgs/by-name
Date: Mon, 11 Nov 2024 23:15:53 +0000
Message-ID: <355301.patch.0d0a2ad4d7b1@nixpkgs.nixlore.dev>
In-Reply-To: <355301@nixpkgs.nixlore.dev>
References: <355301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355301/commits/0d0a2ad4d7b14229bf067f8d6d97f1e2bdd9dff9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/xmlcopyeditor/default.nix         | 63 -------------------
 .../editors/xmlcopyeditor/xmlcopyeditor.patch | 15 -----
 pkgs/by-name/xm/xmlcopyeditor/package.nix     | 60 ++++++++++++++++++
 .../xm/xmlcopyeditor/xmlcopyeditor.patch      | 15 +++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 75 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/editors/xmlcopyeditor/default.nix
 delete mode 100644 pkgs/applications/editors/xmlcopyeditor/xmlcopyeditor.patch
 create mode 100644 pkgs/by-name/xm/xmlcopyeditor/package.nix
 create mode 100644 pkgs/by-name/xm/xmlcopyeditor/xmlcopyeditor.patch

diff --git a/pkgs/applications/editors/xmlcopyeditor/default.nix b/pkgs/applications/editors/xmlcopyeditor/default.nix
deleted file mode 100644
index 0c58d35042ae..000000000000
--- a/pkgs/applications/editors/xmlcopyeditor/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, aspell
-, boost
-, expat
-, intltool
-, pkg-config
-, libxml2
-, libxslt
-, pcre2
-, wxGTK32
-, xercesc
-, Cocoa
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xmlcopyeditor";
-  version = "1.3.1.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/xml-copy-editor/${pname}-${version}.tar.gz";
-    sha256 = "sha256-6HHKl7hqyvF3gJ9vmjLjTT49prJ8KhEEV0qPsJfQfJE=";
-  };
-
-  patches = [ ./xmlcopyeditor.patch ];
-
-  # error: cannot initialize a variable of type 'xmlErrorPtr' (aka '_xmlError *')
-  #        with an rvalue of type 'const xmlError *' (aka 'const _xmlError *')
-  postPatch = ''
-    substituteInPlace src/wraplibxml.cpp \
-      --replace "xmlErrorPtr err" "const xmlError *err"
-  '';
-
-  nativeBuildInputs = [
-    intltool
-    pkg-config
-  ];
-
-  buildInputs = [
-    aspell
-    boost
-    expat
-    libxml2
-    libxslt
-    pcre2
-    wxGTK32
-    xercesc
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Cocoa
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Fast, free, validating XML editor";
-    homepage = "https://xml-copy-editor.sourceforge.io/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ candeira wegank ];
-    mainProgram = "xmlcopyeditor";
-  };
-}
diff --git a/pkgs/applications/editors/xmlcopyeditor/xmlcopyeditor.patch b/pkgs/applications/editors/xmlcopyeditor/xmlcopyeditor.patch
deleted file mode 100644
index 1f35663bdad3..000000000000
--- a/pkgs/applications/editors/xmlcopyeditor/xmlcopyeditor.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/Makefile.in b/src/Makefile.in
-index e2b01fc..7f3a21e 100644
---- a/src/Makefile.in
-+++ b/src/Makefile.in
-@@ -427,8 +427,8 @@ top_srcdir = @top_srcdir@
- # these are the headers for your project
- noinst_HEADERS = $(srcdir)/*.h
- xmlcopyeditordir = ${prefix}/share/xmlcopyeditor
--pixmapdir = /usr/share/pixmaps
--applicationsdir = /usr/share/applications
-+pixmapdir = ${prefix}/share/pixmaps
-+applicationsdir = ${prefix}/share/applications
- 
- # the application source, library search path, and link libraries
- xmlcopyeditor_SOURCES = aboutdialog.cpp \
diff --git a/pkgs/by-name/xm/xmlcopyeditor/package.nix b/pkgs/by-name/xm/xmlcopyeditor/package.nix
new file mode 100644
index 000000000000..413efe921d08
--- /dev/null
+++ b/pkgs/by-name/xm/xmlcopyeditor/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchurl
+, aspell
+, boost
+, expat
+, intltool
+, pkg-config
+, libxml2
+, libxslt
+, pcre2
+, wxGTK32
+, xercesc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xmlcopyeditor";
+  version = "1.3.1.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/xml-copy-editor/${pname}-${version}.tar.gz";
+    sha256 = "sha256-6HHKl7hqyvF3gJ9vmjLjTT49prJ8KhEEV0qPsJfQfJE=";
+  };
+
+  patches = [ ./xmlcopyeditor.patch ];
+
+  # error: cannot initialize a variable of type 'xmlErrorPtr' (aka '_xmlError *')
+  #        with an rvalue of type 'const xmlError *' (aka 'const _xmlError *')
+  postPatch = ''
+    substituteInPlace src/wraplibxml.cpp \
+      --replace "xmlErrorPtr err" "const xmlError *err"
+  '';
+
+  nativeBuildInputs = [
+    intltool
+    pkg-config
+  ];
+
+  buildInputs = [
+    aspell
+    boost
+    expat
+    libxml2
+    libxslt
+    pcre2
+    wxGTK32
+    xercesc
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Fast, free, validating XML editor";
+    homepage = "https://xml-copy-editor.sourceforge.io/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ candeira wegank ];
+    mainProgram = "xmlcopyeditor";
+  };
+}
diff --git a/pkgs/by-name/xm/xmlcopyeditor/xmlcopyeditor.patch b/pkgs/by-name/xm/xmlcopyeditor/xmlcopyeditor.patch
new file mode 100644
index 000000000000..1f35663bdad3
--- /dev/null
+++ b/pkgs/by-name/xm/xmlcopyeditor/xmlcopyeditor.patch
@@ -0,0 +1,15 @@
+diff --git a/src/Makefile.in b/src/Makefile.in
+index e2b01fc..7f3a21e 100644
+--- a/src/Makefile.in
++++ b/src/Makefile.in
+@@ -427,8 +427,8 @@ top_srcdir = @top_srcdir@
+ # these are the headers for your project
+ noinst_HEADERS = $(srcdir)/*.h
+ xmlcopyeditordir = ${prefix}/share/xmlcopyeditor
+-pixmapdir = /usr/share/pixmaps
+-applicationsdir = /usr/share/applications
++pixmapdir = ${prefix}/share/pixmaps
++applicationsdir = ${prefix}/share/applications
+ 
+ # the application source, library search path, and link libraries
+ xmlcopyeditor_SOURCES = aboutdialog.cpp \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3226511390c..cb6d050c45d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16680,10 +16680,6 @@ with pkgs;
     stdenv = gcc9Stdenv;
   };
 
-  xmlcopyeditor = callPackage ../applications/editors/xmlcopyeditor {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   xmp = callPackage ../applications/audio/xmp {
     inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio;
   };
