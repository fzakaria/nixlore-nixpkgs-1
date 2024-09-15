From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elvis: migrate to by-name
Date: Sun, 15 Sep 2024 01:48:24 +0000
Message-ID: <341950.patch.bd780a504001@nixpkgs.nixlore.dev>
In-Reply-To: <341950@nixpkgs.nixlore.dev>
References: <341950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341950/commits/bd780a504001c9a81140cc02b2c84bb43f1f6693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/elvis/default.nix | 49 ---------------------
 pkgs/by-name/el/elvis/package.nix           | 49 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/editors/elvis/default.nix
 create mode 100644 pkgs/by-name/el/elvis/package.nix

diff --git a/pkgs/applications/editors/elvis/default.nix b/pkgs/applications/editors/elvis/default.nix
deleted file mode 100644
index 046aac459b53..000000000000
--- a/pkgs/applications/editors/elvis/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ fetchurl, fetchpatch, lib, stdenv, ncurses }:
-
-stdenv.mkDerivation rec {
-  pname = "elvis";
-  version = "2.2_0";
-
-  src = fetchurl {
-    url = "http://www.the-little-red-haired-girl.org/pub/elvis/elvis-${version}.tar.gz";
-    sha256 = "182fj9qzyq6cjq1r849gpam6nq9smwv9f9xwaq84961p56r6d14s";
-  };
-
-  buildInputs = [ ncurses ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/mbert/elvis/commit/076cf4ad5cc993be0c6195ec0d5d57e5ad8ac1eb.patch";
-      sha256 = "0yzkc1mxjwg09mfmrk20ksa0vfnb2x83ndybwvawq4xjm1qkcahc";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace configure \
-      --replace '-lcurses' '-lncurses'
-  '';
-
-  preConfigure = ''
-    mkdir -p $out/share/man/man1
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/elvis $out/share/elvis/doc
-    cp elvis ref elvtags elvfmt $out/bin
-    cp -R data/* $out/share/elvis
-    cp doc/* $out/share/elvis/doc
-
-    mkdir -p $out/share/man/man1
-    for a in doc/*.man; do
-      cp $a $out/share/man/man1/`basename $a .man`.1
-    done
-  '';
-
-  configureFlags = [ "--ioctl=termios" ];
-
-  meta = {
-    homepage = "http://elvis.the-little-red-haired-girl.org/";
-    description = "Vi clone for Unix and other operating systems";
-    license = lib.licenses.free;
-  };
-}
diff --git a/pkgs/by-name/el/elvis/package.nix b/pkgs/by-name/el/elvis/package.nix
new file mode 100644
index 000000000000..046aac459b53
--- /dev/null
+++ b/pkgs/by-name/el/elvis/package.nix
@@ -0,0 +1,49 @@
+{ fetchurl, fetchpatch, lib, stdenv, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "elvis";
+  version = "2.2_0";
+
+  src = fetchurl {
+    url = "http://www.the-little-red-haired-girl.org/pub/elvis/elvis-${version}.tar.gz";
+    sha256 = "182fj9qzyq6cjq1r849gpam6nq9smwv9f9xwaq84961p56r6d14s";
+  };
+
+  buildInputs = [ ncurses ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/mbert/elvis/commit/076cf4ad5cc993be0c6195ec0d5d57e5ad8ac1eb.patch";
+      sha256 = "0yzkc1mxjwg09mfmrk20ksa0vfnb2x83ndybwvawq4xjm1qkcahc";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace configure \
+      --replace '-lcurses' '-lncurses'
+  '';
+
+  preConfigure = ''
+    mkdir -p $out/share/man/man1
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/elvis $out/share/elvis/doc
+    cp elvis ref elvtags elvfmt $out/bin
+    cp -R data/* $out/share/elvis
+    cp doc/* $out/share/elvis/doc
+
+    mkdir -p $out/share/man/man1
+    for a in doc/*.man; do
+      cp $a $out/share/man/man1/`basename $a .man`.1
+    done
+  '';
+
+  configureFlags = [ "--ioctl=termios" ];
+
+  meta = {
+    homepage = "http://elvis.the-little-red-haired-girl.org/";
+    description = "Vi clone for Unix and other operating systems";
+    license = lib.licenses.free;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7686e7424890..7c4d82f04ae2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29210,8 +29210,6 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
-  elvis = callPackage ../applications/editors/elvis { };
-
   inherit (recurseIntoAttrs (callPackage ../applications/editors/emacs { }))
     emacs28
     emacs28-gtk2
