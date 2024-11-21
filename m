From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] gphoto2: move to by-name
Date: Thu, 21 Nov 2024 07:28:28 +0000
Message-ID: <357786.patch.eacdd9b3fc8f@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/eacdd9b3fc8f64636e483569520820fe36fdb1e6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gphoto2/default.nix  | 51 ---------------------
 pkgs/applications/misc/gphoto2/gphotofs.nix | 24 ----------
 pkgs/by-name/gp/gphoto2/gphotofs.nix        | 24 ++++++++++
 pkgs/by-name/gp/gphoto2/package.nix         | 51 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 -
 5 files changed, 75 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/misc/gphoto2/default.nix
 delete mode 100644 pkgs/applications/misc/gphoto2/gphotofs.nix
 create mode 100644 pkgs/by-name/gp/gphoto2/gphotofs.nix
 create mode 100644 pkgs/by-name/gp/gphoto2/package.nix

diff --git a/pkgs/applications/misc/gphoto2/default.nix b/pkgs/applications/misc/gphoto2/default.nix
deleted file mode 100644
index cf2d0c633c37..000000000000
--- a/pkgs/applications/misc/gphoto2/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config
-, gettext
-, libexif
-, libgphoto2
-, libjpeg
-, libtool
-, popt
-, readline
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gphoto2";
-  version = "2.5.28";
-
-  src = fetchFromGitHub {
-    owner = "gphoto";
-    repo = "gphoto2";
-    rev = "v${version}";
-    sha256 = "sha256-t5EnM4WaDbOTPM+rJW+hQxBgNErnnZEN9lZvxTKoDhA=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    gettext
-    libtool
-  ];
-
-  buildInputs = [
-    libexif
-    libgphoto2
-    libjpeg
-    popt
-    readline
-  ];
-
-  meta = with lib; {
-    description = "Ready to use set of digital camera software applications";
-    longDescription = ''
-
-      A set of command line utilities for manipulating over 1400 different
-      digital cameras. Through libgphoto2, it supports PTP, MTP, and much more..
-
-    '';
-    homepage = "http://www.gphoto.org/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.jcumming ];
-    mainProgram = "gphoto2";
-  };
-}
diff --git a/pkgs/applications/misc/gphoto2/gphotofs.nix b/pkgs/applications/misc/gphoto2/gphotofs.nix
deleted file mode 100644
index 0f1e60ff0165..000000000000
--- a/pkgs/applications/misc/gphoto2/gphotofs.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, stdenv, fetchurl, libtool, pkg-config, libgphoto2, fuse, glib }:
-
-stdenv.mkDerivation rec {
-  pname = "gphoto2fs";
-  version = "0.5.0";
-  src = fetchurl {
-    url="mirror://sourceforge/gphoto/gphotofs/${version}/gphotofs-0.5.tar.bz2";
-    sha256 = "1k23ncbsbh64r7kz050bg31jqamchyswgg9izhzij758d7gc8vk7";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libgphoto2 fuse glib libtool
-  ];
-
-  meta = with lib; {
-    description = "Fuse FS to mount a digital camera";
-    mainProgram = "gphotofs";
-    homepage = "http://www.gphoto.org/";
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-    license = with licenses; [ lgpl2 gpl2 ];
-  };
-}
diff --git a/pkgs/by-name/gp/gphoto2/gphotofs.nix b/pkgs/by-name/gp/gphoto2/gphotofs.nix
new file mode 100644
index 000000000000..0f1e60ff0165
--- /dev/null
+++ b/pkgs/by-name/gp/gphoto2/gphotofs.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchurl, libtool, pkg-config, libgphoto2, fuse, glib }:
+
+stdenv.mkDerivation rec {
+  pname = "gphoto2fs";
+  version = "0.5.0";
+  src = fetchurl {
+    url="mirror://sourceforge/gphoto/gphotofs/${version}/gphotofs-0.5.tar.bz2";
+    sha256 = "1k23ncbsbh64r7kz050bg31jqamchyswgg9izhzij758d7gc8vk7";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libgphoto2 fuse glib libtool
+  ];
+
+  meta = with lib; {
+    description = "Fuse FS to mount a digital camera";
+    mainProgram = "gphotofs";
+    homepage = "http://www.gphoto.org/";
+    maintainers = [ maintainers.raskin ];
+    platforms = platforms.linux;
+    license = with licenses; [ lgpl2 gpl2 ];
+  };
+}
diff --git a/pkgs/by-name/gp/gphoto2/package.nix b/pkgs/by-name/gp/gphoto2/package.nix
new file mode 100644
index 000000000000..cf2d0c633c37
--- /dev/null
+++ b/pkgs/by-name/gp/gphoto2/package.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config
+, gettext
+, libexif
+, libgphoto2
+, libjpeg
+, libtool
+, popt
+, readline
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gphoto2";
+  version = "2.5.28";
+
+  src = fetchFromGitHub {
+    owner = "gphoto";
+    repo = "gphoto2";
+    rev = "v${version}";
+    sha256 = "sha256-t5EnM4WaDbOTPM+rJW+hQxBgNErnnZEN9lZvxTKoDhA=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gettext
+    libtool
+  ];
+
+  buildInputs = [
+    libexif
+    libgphoto2
+    libjpeg
+    popt
+    readline
+  ];
+
+  meta = with lib; {
+    description = "Ready to use set of digital camera software applications";
+    longDescription = ''
+
+      A set of command line utilities for manipulating over 1400 different
+      digital cameras. Through libgphoto2, it supports PTP, MTP, and much more..
+
+    '';
+    homepage = "http://www.gphoto.org/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.jcumming ];
+    mainProgram = "gphoto2";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d5bfc9c671d..a15288b896cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14305,7 +14305,6 @@ with pkgs;
 
   gnunet-gtk = callPackage ../applications/networking/p2p/gnunet/gtk.nix { };
 
-  gphoto2 = callPackage ../applications/misc/gphoto2 { };
 
   gphoto2fs = callPackage ../applications/misc/gphoto2/gphotofs.nix { };
 
