From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gmrun: move to pkgs/by-name
Date: Mon, 21 Oct 2024 08:16:21 +0000
Message-ID: <350178.patch.ad22c7506d44@nixpkgs.nixlore.dev>
In-Reply-To: <350178@nixpkgs.nixlore.dev>
References: <350178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350178/commits/ad22c7506d4444ceee1a3c741027dda5af839ee4
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gmrun/default.nix      | 43 --------------
 .../find-config-file-in-system-etc-dir.patch  | 18 ------
 pkgs/applications/misc/gmrun/gcc43.patch      | 51 ----------------
 .../misc/gmrun/gmrun-0.9.2-xdg.patch          | 58 -------------------
 .../find-config-file-in-system-etc-dir.patch  | 18 ++++++
 pkgs/by-name/gm/gmrun/gcc43.patch             | 51 ++++++++++++++++
 pkgs/by-name/gm/gmrun/gmrun-0.9.2-xdg.patch   | 58 +++++++++++++++++++
 pkgs/by-name/gm/gmrun/package.nix             | 43 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 170 insertions(+), 172 deletions(-)
 delete mode 100644 pkgs/applications/misc/gmrun/default.nix
 delete mode 100644 pkgs/applications/misc/gmrun/find-config-file-in-system-etc-dir.patch
 delete mode 100644 pkgs/applications/misc/gmrun/gcc43.patch
 delete mode 100644 pkgs/applications/misc/gmrun/gmrun-0.9.2-xdg.patch
 create mode 100644 pkgs/by-name/gm/gmrun/find-config-file-in-system-etc-dir.patch
 create mode 100644 pkgs/by-name/gm/gmrun/gcc43.patch
 create mode 100644 pkgs/by-name/gm/gmrun/gmrun-0.9.2-xdg.patch
 create mode 100644 pkgs/by-name/gm/gmrun/package.nix

diff --git a/pkgs/applications/misc/gmrun/default.nix b/pkgs/applications/misc/gmrun/default.nix
deleted file mode 100644
index aa1a3cd46b69..000000000000
--- a/pkgs/applications/misc/gmrun/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, stdenv, fetchurl, glib, gtk2, pkg-config, popt }:
-
-let
-  version = "0.9.2";
-in
-
-stdenv.mkDerivation rec {
-  pname = "gmrun";
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gmrun/${pname}-${version}.tar.gz";
-    sha256 = "180z6hbax1qypy5cyy2z6nn7fzxla4ib47ck8mqwr714ag77na8p";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ glib gtk2 popt ];
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  patches = [
-      ./gcc43.patch
-      ./find-config-file-in-system-etc-dir.patch
-      ./gmrun-0.9.2-xdg.patch
-    ];
-
-  meta = with lib; {
-    description = "Gnome Completion-Run Utility";
-    longDescription = ''
-      A simple program which provides a "run program" window, featuring a bash-like TAB completion.
-      It uses GTK interface.
-      Also, supports CTRL-R / CTRL-S / "!" for searching through history.
-      Running commands in a terminal with CTRL-Enter. URL handlers.
-    '';
-    homepage = "https://sourceforge.net/projects/gmrun/";
-    license = licenses.gpl2;
-    maintainers = [ ];
-    platforms = platforms.all;
-    mainProgram = "gmrun";
-  };
-}
diff --git a/pkgs/applications/misc/gmrun/find-config-file-in-system-etc-dir.patch b/pkgs/applications/misc/gmrun/find-config-file-in-system-etc-dir.patch
deleted file mode 100644
index 12d5370961c0..000000000000
--- a/pkgs/applications/misc/gmrun/find-config-file-in-system-etc-dir.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff -ur gmrun-0.9.2-orig/src/prefs.cc gmrun-0.9.2/src/prefs.cc
---- gmrun-0.9.2-orig/src/prefs.cc	2019-05-02 12:56:39.025088361 +0200
-+++ gmrun-0.9.2/src/prefs.cc	2019-05-02 13:21:51.179778620 +0200
-@@ -31,9 +31,11 @@
- 
- Prefs::Prefs()
- {
--  string file_name = PACKAGE_DATA_DIR"/";
--  file_name += GMRUNRC;
--  init(file_name);
-+  string file_name = "/etc/" GMRUNRC;
-+  if (!init(file_name)) {
-+    file_name = PACKAGE_DATA_DIR "/" GMRUNRC;;
-+    init(file_name);
-+  }
- 
-   file_name = getenv("HOME");
-   if (!file_name.empty()) {
diff --git a/pkgs/applications/misc/gmrun/gcc43.patch b/pkgs/applications/misc/gmrun/gcc43.patch
deleted file mode 100644
index 60e4338e893d..000000000000
--- a/pkgs/applications/misc/gmrun/gcc43.patch
+++ /dev/null
@@ -1,51 +0,0 @@
---- a/src/gtkcompletionline.cc.orig	2003-11-16 11:55:07.000000000 +0100
-+++ a/src/gtkcompletionline.cc	2008-05-08 08:51:22.000000000 +0200
-@@ -29,6 +29,7 @@
- #include <set>
- #include <sstream>
- #include <string>
-+#include <cstring>
- #include <vector>
- using namespace std;
- 
---- a/src/ci_string.h.orig	2001-05-16 16:39:31.000000000 +0200
-+++ a/src/ci_string.h	2008-05-08 08:51:33.000000000 +0200
-@@ -7,6 +7,7 @@
- #define __CI_STRING_H__
- 
- #include <string>
-+#include <cstring>
- #include <ctype.h>
- 
- struct ci_char_traits : public std::char_traits<char>
---- a/src/prefs.cc.orig	2002-08-16 12:48:22.000000000 +0200
-+++ a/src/prefs.cc	2008-05-08 08:51:54.000000000 +0200
-@@ -13,6 +13,7 @@
- #include <fstream>
- #include <iostream>
- #include <stdio.h>
-+#include <stdlib.h>
- 
- #include <list>
- 
---- a/src/main.cc.orig	2003-11-16 11:55:07.000000000 +0100
-+++ a/src/main.cc	2008-05-08 09:03:11.000000000 +0200
-@@ -14,6 +14,7 @@
- #include <gdk/gdkkeysyms.h>
- 
- #include <string>
-+#include <cstring>
- #include <iostream>
- #include <sstream>
- #include <vector>
-
---- a/src/gtkcompletionline.cc.orig	2009-06-19 22:38:14.000000000 +0400
-+++ a/src/gtkcompletionline.cc	2009-06-19 22:37:14.000000000 +0400
-@@ -376,7 +377,7 @@
-   return 0;
- }
- 
--int my_alphasort(const void* va, const void* vb) {
-+int my_alphasort(const dirent** va, const dirent** vb) {
-   const struct dirent** a = (const struct dirent**)va;
-   const struct dirent** b = (const struct dirent**)vb;
diff --git a/pkgs/applications/misc/gmrun/gmrun-0.9.2-xdg.patch b/pkgs/applications/misc/gmrun/gmrun-0.9.2-xdg.patch
deleted file mode 100644
index b5cd41a3c5b4..000000000000
--- a/pkgs/applications/misc/gmrun/gmrun-0.9.2-xdg.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-diff -ur a/src/history.cc src/history.cc
---- a/src/history.cc	2002-08-17 15:19:31.000000000 +0200
-+++ a/src/history.cc	2012-06-04 23:42:35.314653414 +0200
-@@ -24,8 +24,15 @@
- HistoryFile::HistoryFile()
- {
-   m_file_entries = 0;
--  m_filename = g_get_home_dir();
--  m_filename += "/.gmrun_history";
-+  const char* filename = getenv("XDG_CACHE_HOME");
-+  if (filename != 0 && *filename != '\0') {
-+    m_filename = filename;
-+    m_filename += "/gmrun_history";
-+  }
-+  else {
-+    m_filename = g_get_home_dir();
-+    m_filename += "/.gmrun_history";
-+  }
-   m_current = 0;
-   m_default_set = false;
-   read_the_file();
-diff -ur a/src/prefs.cc src/prefs.cc
---- a/src/prefs.cc	2012-06-04 22:35:00.671949439 +0200
-+++ a/src/prefs.cc	2012-06-04 23:24:24.184445962 +0200
-@@ -35,12 +35,29 @@
-   file_name += GMRUNRC;
-   init(file_name);
- 
--  file_name = getenv("HOME");
--  if (!file_name.empty()) {
-+  file_name.clear();
-+  const char* filename = getenv("XDG_CONFIG_HOME");
-+  if (filename != 0 && *filename != '\0') {
-+    file_name = filename;
-     string::iterator i = file_name.end() - 1;
--    if (*i == '/') file_name.erase(i);
--    file_name += "/.";
-+    if (*i != '/') {
-+      file_name += '/';
-+    }
-     file_name += GMRUNRC;
-+  }
-+  else {
-+    filename = getenv("HOME");
-+    if (filename != 0 && *filename != '\0') {
-+      file_name = filename;
-+      string::iterator i = file_name.end() - 1;
-+      if (*i != '/') {
-+        file_name += '/';
-+      }
-+      file_name += '.';
-+      file_name += GMRUNRC;
-+    }
-+  }
-+  if (!file_name.empty()) {
-     init(file_name);
-   }
- }
diff --git a/pkgs/by-name/gm/gmrun/find-config-file-in-system-etc-dir.patch b/pkgs/by-name/gm/gmrun/find-config-file-in-system-etc-dir.patch
new file mode 100644
index 000000000000..12d5370961c0
--- /dev/null
+++ b/pkgs/by-name/gm/gmrun/find-config-file-in-system-etc-dir.patch
@@ -0,0 +1,18 @@
+diff -ur gmrun-0.9.2-orig/src/prefs.cc gmrun-0.9.2/src/prefs.cc
+--- gmrun-0.9.2-orig/src/prefs.cc	2019-05-02 12:56:39.025088361 +0200
++++ gmrun-0.9.2/src/prefs.cc	2019-05-02 13:21:51.179778620 +0200
+@@ -31,9 +31,11 @@
+ 
+ Prefs::Prefs()
+ {
+-  string file_name = PACKAGE_DATA_DIR"/";
+-  file_name += GMRUNRC;
+-  init(file_name);
++  string file_name = "/etc/" GMRUNRC;
++  if (!init(file_name)) {
++    file_name = PACKAGE_DATA_DIR "/" GMRUNRC;;
++    init(file_name);
++  }
+ 
+   file_name = getenv("HOME");
+   if (!file_name.empty()) {
diff --git a/pkgs/by-name/gm/gmrun/gcc43.patch b/pkgs/by-name/gm/gmrun/gcc43.patch
new file mode 100644
index 000000000000..60e4338e893d
--- /dev/null
+++ b/pkgs/by-name/gm/gmrun/gcc43.patch
@@ -0,0 +1,51 @@
+--- a/src/gtkcompletionline.cc.orig	2003-11-16 11:55:07.000000000 +0100
++++ a/src/gtkcompletionline.cc	2008-05-08 08:51:22.000000000 +0200
+@@ -29,6 +29,7 @@
+ #include <set>
+ #include <sstream>
+ #include <string>
++#include <cstring>
+ #include <vector>
+ using namespace std;
+ 
+--- a/src/ci_string.h.orig	2001-05-16 16:39:31.000000000 +0200
++++ a/src/ci_string.h	2008-05-08 08:51:33.000000000 +0200
+@@ -7,6 +7,7 @@
+ #define __CI_STRING_H__
+ 
+ #include <string>
++#include <cstring>
+ #include <ctype.h>
+ 
+ struct ci_char_traits : public std::char_traits<char>
+--- a/src/prefs.cc.orig	2002-08-16 12:48:22.000000000 +0200
++++ a/src/prefs.cc	2008-05-08 08:51:54.000000000 +0200
+@@ -13,6 +13,7 @@
+ #include <fstream>
+ #include <iostream>
+ #include <stdio.h>
++#include <stdlib.h>
+ 
+ #include <list>
+ 
+--- a/src/main.cc.orig	2003-11-16 11:55:07.000000000 +0100
++++ a/src/main.cc	2008-05-08 09:03:11.000000000 +0200
+@@ -14,6 +14,7 @@
+ #include <gdk/gdkkeysyms.h>
+ 
+ #include <string>
++#include <cstring>
+ #include <iostream>
+ #include <sstream>
+ #include <vector>
+
+--- a/src/gtkcompletionline.cc.orig	2009-06-19 22:38:14.000000000 +0400
++++ a/src/gtkcompletionline.cc	2009-06-19 22:37:14.000000000 +0400
+@@ -376,7 +377,7 @@
+   return 0;
+ }
+ 
+-int my_alphasort(const void* va, const void* vb) {
++int my_alphasort(const dirent** va, const dirent** vb) {
+   const struct dirent** a = (const struct dirent**)va;
+   const struct dirent** b = (const struct dirent**)vb;
diff --git a/pkgs/by-name/gm/gmrun/gmrun-0.9.2-xdg.patch b/pkgs/by-name/gm/gmrun/gmrun-0.9.2-xdg.patch
new file mode 100644
index 000000000000..b5cd41a3c5b4
--- /dev/null
+++ b/pkgs/by-name/gm/gmrun/gmrun-0.9.2-xdg.patch
@@ -0,0 +1,58 @@
+diff -ur a/src/history.cc src/history.cc
+--- a/src/history.cc	2002-08-17 15:19:31.000000000 +0200
++++ a/src/history.cc	2012-06-04 23:42:35.314653414 +0200
+@@ -24,8 +24,15 @@
+ HistoryFile::HistoryFile()
+ {
+   m_file_entries = 0;
+-  m_filename = g_get_home_dir();
+-  m_filename += "/.gmrun_history";
++  const char* filename = getenv("XDG_CACHE_HOME");
++  if (filename != 0 && *filename != '\0') {
++    m_filename = filename;
++    m_filename += "/gmrun_history";
++  }
++  else {
++    m_filename = g_get_home_dir();
++    m_filename += "/.gmrun_history";
++  }
+   m_current = 0;
+   m_default_set = false;
+   read_the_file();
+diff -ur a/src/prefs.cc src/prefs.cc
+--- a/src/prefs.cc	2012-06-04 22:35:00.671949439 +0200
++++ a/src/prefs.cc	2012-06-04 23:24:24.184445962 +0200
+@@ -35,12 +35,29 @@
+   file_name += GMRUNRC;
+   init(file_name);
+ 
+-  file_name = getenv("HOME");
+-  if (!file_name.empty()) {
++  file_name.clear();
++  const char* filename = getenv("XDG_CONFIG_HOME");
++  if (filename != 0 && *filename != '\0') {
++    file_name = filename;
+     string::iterator i = file_name.end() - 1;
+-    if (*i == '/') file_name.erase(i);
+-    file_name += "/.";
++    if (*i != '/') {
++      file_name += '/';
++    }
+     file_name += GMRUNRC;
++  }
++  else {
++    filename = getenv("HOME");
++    if (filename != 0 && *filename != '\0') {
++      file_name = filename;
++      string::iterator i = file_name.end() - 1;
++      if (*i != '/') {
++        file_name += '/';
++      }
++      file_name += '.';
++      file_name += GMRUNRC;
++    }
++  }
++  if (!file_name.empty()) {
+     init(file_name);
+   }
+ }
diff --git a/pkgs/by-name/gm/gmrun/package.nix b/pkgs/by-name/gm/gmrun/package.nix
new file mode 100644
index 000000000000..aa1a3cd46b69
--- /dev/null
+++ b/pkgs/by-name/gm/gmrun/package.nix
@@ -0,0 +1,43 @@
+{ lib, stdenv, fetchurl, glib, gtk2, pkg-config, popt }:
+
+let
+  version = "0.9.2";
+in
+
+stdenv.mkDerivation rec {
+  pname = "gmrun";
+  inherit version;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/gmrun/${pname}-${version}.tar.gz";
+    sha256 = "180z6hbax1qypy5cyy2z6nn7fzxla4ib47ck8mqwr714ag77na8p";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ glib gtk2 popt ];
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  patches = [
+      ./gcc43.patch
+      ./find-config-file-in-system-etc-dir.patch
+      ./gmrun-0.9.2-xdg.patch
+    ];
+
+  meta = with lib; {
+    description = "Gnome Completion-Run Utility";
+    longDescription = ''
+      A simple program which provides a "run program" window, featuring a bash-like TAB completion.
+      It uses GTK interface.
+      Also, supports CTRL-R / CTRL-S / "!" for searching through history.
+      Running commands in a terminal with CTRL-Enter. URL handlers.
+    '';
+    homepage = "https://sourceforge.net/projects/gmrun/";
+    license = licenses.gpl2;
+    maintainers = [ ];
+    platforms = platforms.all;
+    mainProgram = "gmrun";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85dc76a96bfc..a560dfb27043 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29502,8 +29502,6 @@ with pkgs;
 
   gitolite = callPackage ../applications/version-management/gitolite { };
 
-  gmrun = callPackage ../applications/misc/gmrun { };
-
   goffice = callPackage ../development/libraries/goffice { };
 
   gtkterm = callPackage ../tools/misc/gtkterm { };
