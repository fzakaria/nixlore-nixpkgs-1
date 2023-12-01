From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ytree: migrate to by-name
Date: Fri, 01 Dec 2023 15:42:20 +0000
Message-ID: <271469.patch.e6ab988be0c1@nixpkgs.nixlore.dev>
In-Reply-To: <271469@nixpkgs.nixlore.dev>
References: <271469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271469/commits/e6ab988be0c19258652dca0c81c6964725bba324
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ytree/0001-use-prefix-and-gzip-n.diff     | 39 ----------------
 .../file-managers/ytree/default.nix           | 46 -------------------
 .../yt/ytree/0001-use-prefix-and-gzip-n.diff  | 39 ++++++++++++++++
 pkgs/by-name/yt/ytree/package.nix             | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 85 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/ytree/0001-use-prefix-and-gzip-n.diff
 delete mode 100644 pkgs/applications/file-managers/ytree/default.nix
 create mode 100644 pkgs/by-name/yt/ytree/0001-use-prefix-and-gzip-n.diff
 create mode 100644 pkgs/by-name/yt/ytree/package.nix

diff --git a/pkgs/applications/file-managers/ytree/0001-use-prefix-and-gzip-n.diff b/pkgs/applications/file-managers/ytree/0001-use-prefix-and-gzip-n.diff
deleted file mode 100644
index 7a682ce7e4c6..000000000000
--- a/pkgs/applications/file-managers/ytree/0001-use-prefix-and-gzip-n.diff
+++ /dev/null
@@ -1,39 +0,0 @@
-diff -Naur ytree-2.06-old/Makefile ytree-2.06-new/Makefile
---- ytree-2.06-old/Makefile	2023-11-26 06:15:34.000000000 -0300
-+++ ytree-2.06-new/Makefile	2023-12-01 12:25:36.641958285 -0300
-@@ -11,13 +11,13 @@
- # ADD_CFLAGS: Add -DVI_KEYS if you want vi-cursor-keys
- #
- 
--DESTDIR     = /usr
-+PREFIX      = /usr
- 
- ADD_CFLAGS  = -O # -DVI_KEYS
- 
--BINDIR      = $(DESTDIR)/bin
--MANDIR      = $(DESTDIR)/share/man/man1
--MANESDIR    = $(DESTDIR)/share/man/es/man1
-+BINDIR      = $(DESTDIR)$(PREFIX)/bin
-+MANDIR      = $(DESTDIR)$(PREFIX)/share/man/man1
-+MANESDIR    = $(DESTDIR)$(PREFIX)/share/man/es/man1
- 
- 
- # Uncomment the lines for your system (default is linux)
-@@ -224,14 +224,14 @@
- 
- install:	$(MAIN)
- 		install $(MAIN) $(BINDIR)
--		gzip -9c ytree.1 > ytree.1.gz
-+		gzip -n -9c ytree.1 > ytree.1.gz
- 		if [ -d $(MANDIR) ]; then install -m 0644 ytree.1.gz  $(MANDIR)/; fi
--		gzip -9c ytree.1.es > ytree.1.es.gz
-+		gzip -n -9c ytree.1.es > ytree.1.es.gz
- 		if [ -d $(MANESDIR) ]; then install -m 0644 ytree.1.es.gz $(MANESDIR)/; fi
- 
- clean:
- 		rm -f core *.o *~ *.orig *.bak 
--		
-+
- clobber:	clean
- 		rm -f $(MAIN) ytree.1.es.gz ytree.1.gz
- 
diff --git a/pkgs/applications/file-managers/ytree/default.nix b/pkgs/applications/file-managers/ytree/default.nix
deleted file mode 100644
index 6307d39b6629..000000000000
--- a/pkgs/applications/file-managers/ytree/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, ncurses
-, readline
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ytree";
-  version = "2.06";
-
-  src = fetchurl {
-    url = "https://han.de/~werner/ytree-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QRqI779ZnnytVUC7A7Zt0zyWexRwBnp+CVQcNvnvWeY=";
-  };
-
-  patches = [
-    # Two fixups (because diff files can't be smaller):
-    # - Create PREFIX instead of using DESTDIR
-    # - use gzip without timestamp, to improve reproducibility
-    ./0001-use-prefix-and-gzip-n.diff
-  ];
-
-  buildInputs = [
-    ncurses
-    readline
-  ];
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-  installFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  preInstall = ''
-    mkdir -p $out/bin $out/share/man/man1
-  '';
-
-  meta = {
-    homepage = "https://www.han.de/~werner/ytree.html";
-    description = "A curses-based file manager similar to DOS Xtree(TM)";
-    license = with lib.licenses; [ gpl2Plus ];
-    mainProgram = "ytree";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
-# TODO: X11 support
diff --git a/pkgs/by-name/yt/ytree/0001-use-prefix-and-gzip-n.diff b/pkgs/by-name/yt/ytree/0001-use-prefix-and-gzip-n.diff
new file mode 100644
index 000000000000..7a682ce7e4c6
--- /dev/null
+++ b/pkgs/by-name/yt/ytree/0001-use-prefix-and-gzip-n.diff
@@ -0,0 +1,39 @@
+diff -Naur ytree-2.06-old/Makefile ytree-2.06-new/Makefile
+--- ytree-2.06-old/Makefile	2023-11-26 06:15:34.000000000 -0300
++++ ytree-2.06-new/Makefile	2023-12-01 12:25:36.641958285 -0300
+@@ -11,13 +11,13 @@
+ # ADD_CFLAGS: Add -DVI_KEYS if you want vi-cursor-keys
+ #
+ 
+-DESTDIR     = /usr
++PREFIX      = /usr
+ 
+ ADD_CFLAGS  = -O # -DVI_KEYS
+ 
+-BINDIR      = $(DESTDIR)/bin
+-MANDIR      = $(DESTDIR)/share/man/man1
+-MANESDIR    = $(DESTDIR)/share/man/es/man1
++BINDIR      = $(DESTDIR)$(PREFIX)/bin
++MANDIR      = $(DESTDIR)$(PREFIX)/share/man/man1
++MANESDIR    = $(DESTDIR)$(PREFIX)/share/man/es/man1
+ 
+ 
+ # Uncomment the lines for your system (default is linux)
+@@ -224,14 +224,14 @@
+ 
+ install:	$(MAIN)
+ 		install $(MAIN) $(BINDIR)
+-		gzip -9c ytree.1 > ytree.1.gz
++		gzip -n -9c ytree.1 > ytree.1.gz
+ 		if [ -d $(MANDIR) ]; then install -m 0644 ytree.1.gz  $(MANDIR)/; fi
+-		gzip -9c ytree.1.es > ytree.1.es.gz
++		gzip -n -9c ytree.1.es > ytree.1.es.gz
+ 		if [ -d $(MANESDIR) ]; then install -m 0644 ytree.1.es.gz $(MANESDIR)/; fi
+ 
+ clean:
+ 		rm -f core *.o *~ *.orig *.bak 
+-		
++
+ clobber:	clean
+ 		rm -f $(MAIN) ytree.1.es.gz ytree.1.gz
+ 
diff --git a/pkgs/by-name/yt/ytree/package.nix b/pkgs/by-name/yt/ytree/package.nix
new file mode 100644
index 000000000000..6307d39b6629
--- /dev/null
+++ b/pkgs/by-name/yt/ytree/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchurl
+, ncurses
+, readline
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ytree";
+  version = "2.06";
+
+  src = fetchurl {
+    url = "https://han.de/~werner/ytree-${finalAttrs.version}.tar.gz";
+    hash = "sha256-QRqI779ZnnytVUC7A7Zt0zyWexRwBnp+CVQcNvnvWeY=";
+  };
+
+  patches = [
+    # Two fixups (because diff files can't be smaller):
+    # - Create PREFIX instead of using DESTDIR
+    # - use gzip without timestamp, to improve reproducibility
+    ./0001-use-prefix-and-gzip-n.diff
+  ];
+
+  buildInputs = [
+    ncurses
+    readline
+  ];
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  preInstall = ''
+    mkdir -p $out/bin $out/share/man/man1
+  '';
+
+  meta = {
+    homepage = "https://www.han.de/~werner/ytree.html";
+    description = "A curses-based file manager similar to DOS Xtree(TM)";
+    license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "ytree";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
+# TODO: X11 support
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a971c26f4b6..3009eddf94f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3008,8 +3008,6 @@ with pkgs;
 
   xplorer = callPackage ../applications/file-managers/xplorer { };
 
-  ytree = callPackage ../applications/file-managers/ytree { };
-
   johnny-reborn-engine = callPackage ../applications/misc/johnny-reborn { };
 
   johnny-reborn = callPackage ../applications/misc/johnny-reborn/with-data.nix { };
