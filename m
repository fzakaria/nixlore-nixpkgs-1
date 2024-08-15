From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xwiimote: migrate to pkgs/by-name
Date: Thu, 15 Aug 2024 04:05:32 +0000
Message-ID: <334769.patch.e7a34072231a@nixpkgs.nixlore.dev>
In-Reply-To: <334769@nixpkgs.nixlore.dev>
References: <334769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334769/commits/e7a34072231a9cd9fd9a03f8671f0e0b89f00d7a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwiimote/package.nix   | 29 ++++++++++++++++++++++++++
 pkgs/misc/drivers/xwiimote/default.nix | 29 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/xw/xwiimote/package.nix
 delete mode 100644 pkgs/misc/drivers/xwiimote/default.nix

diff --git a/pkgs/by-name/xw/xwiimote/package.nix b/pkgs/by-name/xw/xwiimote/package.nix
new file mode 100644
index 000000000000..14f22c9463ed
--- /dev/null
+++ b/pkgs/by-name/xw/xwiimote/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, udev, ncurses, pkg-config, fetchurl, bluez }:
+
+stdenv.mkDerivation rec {
+  pname = "xwiimote";
+  version = "2";
+
+  src = fetchurl {
+    url = "https://github.com/dvdhrm/xwiimote/releases/download/xwiimote-${version}/xwiimote-${version}.tar.xz";
+    sha256 = "1g9cbhblll47l300zr999xr51x2g98y49l222f77fhswd12kjzhd";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ncurses bluez ];
+
+  configureFlags = [ "--with-doxygen=no" ];
+
+  meta = {
+    homepage = "https://dvdhrm.github.io/xwiimote";
+    description = "Userspace utilities to control connected Nintendo Wii Remotes";
+    mainProgram = "xwiishow";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+  };
+
+  postInstallPhase = ''
+    mkdir -p "$out/etc/X11/xorg.conf.d/"
+    cp "res/50-xorg-fix-xwiimote.conf" "$out/etc/X11/xorg.conf.d/50-fix-xwiimote.conf"
+  '';
+}
diff --git a/pkgs/misc/drivers/xwiimote/default.nix b/pkgs/misc/drivers/xwiimote/default.nix
deleted file mode 100644
index 14f22c9463ed..000000000000
--- a/pkgs/misc/drivers/xwiimote/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, udev, ncurses, pkg-config, fetchurl, bluez }:
-
-stdenv.mkDerivation rec {
-  pname = "xwiimote";
-  version = "2";
-
-  src = fetchurl {
-    url = "https://github.com/dvdhrm/xwiimote/releases/download/xwiimote-${version}/xwiimote-${version}.tar.xz";
-    sha256 = "1g9cbhblll47l300zr999xr51x2g98y49l222f77fhswd12kjzhd";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ udev ncurses bluez ];
-
-  configureFlags = [ "--with-doxygen=no" ];
-
-  meta = {
-    homepage = "https://dvdhrm.github.io/xwiimote";
-    description = "Userspace utilities to control connected Nintendo Wii Remotes";
-    mainProgram = "xwiishow";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-  };
-
-  postInstallPhase = ''
-    mkdir -p "$out/etc/X11/xorg.conf.d/"
-    cp "res/50-xorg-fix-xwiimote.conf" "$out/etc/X11/xorg.conf.d/50-fix-xwiimote.conf"
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b83636dbee8..cc21a88cfddc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39494,8 +39494,6 @@ with pkgs;
 
   xva-img = callPackage ../tools/virtualization/xva-img { };
 
-  xwiimote = callPackage ../misc/drivers/xwiimote { };
-
   xzoom = callPackage ../tools/X11/xzoom { };
 
   yacreader = libsForQt5.callPackage ../applications/graphics/yacreader { };
