From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libcdio: move to by-name
Date: Tue, 25 Mar 2025 17:04:34 +0000
Message-ID: <393134.patch.0fb6da6ff12b@nixpkgs.nixlore.dev>
In-Reply-To: <393134@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134/commits/0fb6da6ff12b6007c9d8727d4ef05e7870f8734c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdio/package.nix           | 56 +++++++++++++++++++
 .../development/libraries/libcdio/default.nix | 56 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/li/libcdio/package.nix
 delete mode 100644 pkgs/development/libraries/libcdio/default.nix

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
new file mode 100644
index 000000000000..dc8011e252f3
--- /dev/null
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libcddb,
+  pkg-config,
+  ncurses,
+  help2man,
+  libiconv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcdio";
+  version = "2.2.0";
+
+  src = fetchurl {
+    url = "https://github.com/libcdio/libcdio/releases/download/${version}/${pname}-${version}.tar.bz2";
+    hash = "sha256-b4+99NGJz2Pyp6FUnFFs1yDHsiLHqq28kkom50WkhTk=";
+  };
+
+  env = lib.optionalAttrs stdenv.is32bit {
+    NIX_CFLAGS_COMPILE = "-D_LARGEFILE64_SOURCE";
+  };
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    help2man
+  ];
+
+  buildInputs = [
+    libcddb
+    libiconv
+    ncurses
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = with lib; {
+    description = "Library for OS-independent CD-ROM and CD image access";
+    longDescription = ''
+      GNU libcdio is a library for OS-independent CD-ROM and
+      CD image access.  It includes a library for working with
+      ISO-9660 filesystems (libiso9660), as well as utility
+      programs such as an audio CD player and an extractor.
+    '';
+    homepage = "https://www.gnu.org/software/libcdio/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
deleted file mode 100644
index dc8011e252f3..000000000000
--- a/pkgs/development/libraries/libcdio/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libcddb,
-  pkg-config,
-  ncurses,
-  help2man,
-  libiconv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libcdio";
-  version = "2.2.0";
-
-  src = fetchurl {
-    url = "https://github.com/libcdio/libcdio/releases/download/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-b4+99NGJz2Pyp6FUnFFs1yDHsiLHqq28kkom50WkhTk=";
-  };
-
-  env = lib.optionalAttrs stdenv.is32bit {
-    NIX_CFLAGS_COMPILE = "-D_LARGEFILE64_SOURCE";
-  };
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    help2man
-  ];
-
-  buildInputs = [
-    libcddb
-    libiconv
-    ncurses
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  meta = with lib; {
-    description = "Library for OS-independent CD-ROM and CD image access";
-    longDescription = ''
-      GNU libcdio is a library for OS-independent CD-ROM and
-      CD image access.  It includes a library for working with
-      ISO-9660 filesystems (libiso9660), as well as utility
-      programs such as an audio CD player and an extractor.
-    '';
-    homepage = "https://www.gnu.org/software/libcdio/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4b533419194..26f5ce1d9c42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9311,8 +9311,6 @@ with pkgs;
 
   libcef = callPackage ../development/libraries/libcef { };
 
-  libcdio = callPackage ../development/libraries/libcdio { };
-
   libcdio-paranoia = callPackage ../development/libraries/libcdio-paranoia {
     inherit (darwin.apple_sdk.frameworks) DiskArbitration IOKit;
   };
