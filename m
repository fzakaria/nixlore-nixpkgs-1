From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xfe: move to by-name
Date: Sun, 11 May 2025 04:04:21 +0000
Message-ID: <406053.patch.c523570c9116@nixpkgs.nixlore.dev>
In-Reply-To: <406053@nixpkgs.nixlore.dev>
References: <406053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406053/commits/c523570c911679a8d31cfa8087c9d2be906b2c0b
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/xfe/default.nix             | 62 -------------------
 pkgs/by-name/xf/xfe/package.nix               | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 63 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/xfe/default.nix
 create mode 100644 pkgs/by-name/xf/xfe/package.nix

diff --git a/pkgs/applications/file-managers/xfe/default.nix b/pkgs/applications/file-managers/xfe/default.nix
deleted file mode 100644
index 1f28b59322fc..000000000000
--- a/pkgs/applications/file-managers/xfe/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fox,
-  fontconfig,
-  freetype,
-  pkg-config,
-  gettext,
-  xcbutil,
-  gcc,
-  intltool,
-  file,
-  libpng,
-  xorg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xfe";
-  version = "2.0.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/xfe/xfe-${version}.tar.xz";
-    sha256 = "sha256-vlu0yshT72rWQB0aqCleIsdJSZ4kEL8MUsYET1VqJbM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-  buildInputs = [
-    fox
-    gettext
-    xcbutil
-    gcc
-    file
-    libpng
-    fontconfig
-    freetype
-    xorg.libX11
-    xorg.libXft
-  ];
-
-  preConfigure = ''
-    sed -i s,/usr/share/xfe,$out/share/xfe, src/xfedefs.h
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "MS-Explorer like file manager for X";
-    longDescription = ''
-      X File Explorer (Xfe) is an MS-Explorer like file manager for X.
-      It is based on the popular, but discontinued, X Win Commander, which was developed by Maxim Baranov.
-      Xfe aims to be the filemanager of choice for all the Unix addicts!
-    '';
-    homepage = "https://sourceforge.net/projects/xfe/";
-    license = licenses.gpl2;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/xf/xfe/package.nix b/pkgs/by-name/xf/xfe/package.nix
new file mode 100644
index 000000000000..1f28b59322fc
--- /dev/null
+++ b/pkgs/by-name/xf/xfe/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fox,
+  fontconfig,
+  freetype,
+  pkg-config,
+  gettext,
+  xcbutil,
+  gcc,
+  intltool,
+  file,
+  libpng,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfe";
+  version = "2.0.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/xfe/xfe-${version}.tar.xz";
+    sha256 = "sha256-vlu0yshT72rWQB0aqCleIsdJSZ4kEL8MUsYET1VqJbM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+  ];
+  buildInputs = [
+    fox
+    gettext
+    xcbutil
+    gcc
+    file
+    libpng
+    fontconfig
+    freetype
+    xorg.libX11
+    xorg.libXft
+  ];
+
+  preConfigure = ''
+    sed -i s,/usr/share/xfe,$out/share/xfe, src/xfedefs.h
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "MS-Explorer like file manager for X";
+    longDescription = ''
+      X File Explorer (Xfe) is an MS-Explorer like file manager for X.
+      It is based on the popular, but discontinued, X Win Commander, which was developed by Maxim Baranov.
+      Xfe aims to be the filemanager of choice for all the Unix addicts!
+    '';
+    homepage = "https://sourceforge.net/projects/xfe/";
+    license = licenses.gpl2;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a32c295c8ba3..3e80b0e5c643 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1533,7 +1533,7 @@ with pkgs;
     inherit lib udisks2 python3;
   };
 
-  xfe = callPackage ../applications/file-managers/xfe {
+  xfe = callPackage ../by-name/xf/xfe/package.nix {
     fox = fox_1_6;
   };
 
