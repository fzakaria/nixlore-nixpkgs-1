From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] djview: move to pkgs/by-name
Date: Thu, 22 May 2025 15:47:03 +0000
Message-ID: <409807.patch.86adc4bf3e0d@nixpkgs.nixlore.dev>
In-Reply-To: <409807@nixpkgs.nixlore.dev>
References: <409807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409807/commits/86adc4bf3e0d45ada9914667878721f04266d553
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/djview/default.nix | 87 -------------------
 pkgs/by-name/dj/djview/package.nix            | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 87 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/applications/graphics/djview/default.nix
 create mode 100644 pkgs/by-name/dj/djview/package.nix

diff --git a/pkgs/applications/graphics/djview/default.nix b/pkgs/applications/graphics/djview/default.nix
deleted file mode 100644
index bf8ccce9fe00..000000000000
--- a/pkgs/applications/graphics/djview/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoconf,
-  automake,
-  libtool,
-  pkg-config,
-  djvulibre,
-  libsForQt5,
-  xorg,
-  libtiff,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "djview";
-  version = "4.12";
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "mirror://sourceforge/djvu/${pname}-${version}.tar.gz";
-    hash = "sha256-VnPGqLfhlbkaFyCyQJGRW4FF3jSHnbEVi8k2sQDq8+M=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-    pkg-config
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    djvulibre
-    libsForQt5.qtbase
-    xorg.libXt
-    libtiff
-  ];
-
-  preConfigure = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  configureFlags = [
-    "--disable-silent-rules"
-    "--disable-dependency-tracking"
-    "--with-x"
-    "--with-tiff"
-    "--disable-nsdejavu" # 2023-11-14: modern browsers have dropped support for NPAPI
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-mac";
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Portable DjVu viewer (Qt5) and browser (nsdejavu) plugin";
-    mainProgram = "djview";
-    homepage = "https://djvu.sourceforge.net/djview4.html";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ Anton-Latukha ];
-    longDescription = ''
-      The portable DjVu viewer (Qt5) and browser (nsdejavu) plugin.
-
-      Djview highlights:
-        - entirely based on the public DjVulibre api.
-        - entirely written in portable Qt5.
-        - works natively under Unix/X11, MS Windows, and macOS X.
-        - continuous scrolling of pages
-        - side-by-side display of pages
-        - ability to specify a url to the djview command
-        - all plugin and cgi options available from the command line
-        - all silly annotations implemented
-        - display thumbnails as a grid
-        - display outlines
-        - page names supported (see djvused command set-page-title)
-        - metadata dialog (see djvused command set-meta)
-        - implemented as reusable Qt widgets
-
-      nsdejavu: browser plugin for DjVu. It internally uses djview.
-      Has CGI-style arguments to configure the view of document (see man).
-    '';
-  };
-}
diff --git a/pkgs/by-name/dj/djview/package.nix b/pkgs/by-name/dj/djview/package.nix
new file mode 100644
index 000000000000..bf8ccce9fe00
--- /dev/null
+++ b/pkgs/by-name/dj/djview/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoconf,
+  automake,
+  libtool,
+  pkg-config,
+  djvulibre,
+  libsForQt5,
+  xorg,
+  libtiff,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "djview";
+  version = "4.12";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "mirror://sourceforge/djvu/${pname}-${version}.tar.gz";
+    hash = "sha256-VnPGqLfhlbkaFyCyQJGRW4FF3jSHnbEVi8k2sQDq8+M=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    djvulibre
+    libsForQt5.qtbase
+    xorg.libXt
+    libtiff
+  ];
+
+  preConfigure = ''
+    NOCONFIGURE=1 ./autogen.sh
+  '';
+
+  configureFlags = [
+    "--disable-silent-rules"
+    "--disable-dependency-tracking"
+    "--with-x"
+    "--with-tiff"
+    "--disable-nsdejavu" # 2023-11-14: modern browsers have dropped support for NPAPI
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-mac";
+
+  meta = with lib; {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Portable DjVu viewer (Qt5) and browser (nsdejavu) plugin";
+    mainProgram = "djview";
+    homepage = "https://djvu.sourceforge.net/djview4.html";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ Anton-Latukha ];
+    longDescription = ''
+      The portable DjVu viewer (Qt5) and browser (nsdejavu) plugin.
+
+      Djview highlights:
+        - entirely based on the public DjVulibre api.
+        - entirely written in portable Qt5.
+        - works natively under Unix/X11, MS Windows, and macOS X.
+        - continuous scrolling of pages
+        - side-by-side display of pages
+        - ability to specify a url to the djview command
+        - all plugin and cgi options available from the command line
+        - all silly annotations implemented
+        - display thumbnails as a grid
+        - display outlines
+        - page names supported (see djvused command set-page-title)
+        - metadata dialog (see djvused command set-meta)
+        - implemented as reusable Qt widgets
+
+      nsdejavu: browser plugin for DjVu. It internally uses djview.
+      Has CGI-style arguments to configure the view of document (see man).
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d775e24bc64a..4788211ab2f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12149,7 +12149,6 @@ with pkgs;
 
   djv = callPackage ../by-name/dj/djv/package.nix { openexr = openexr_2; };
 
-  djview = callPackage ../applications/graphics/djview { };
   djview4 = djview;
 
   dmenu = callPackage ../applications/misc/dmenu { };
