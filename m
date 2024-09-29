From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libbde: move to by-name; nixfmt
Date: Sun, 29 Sep 2024 11:04:53 +0000
Message-ID: <345282.patch.0f736cf05eba@nixpkgs.nixlore.dev>
In-Reply-To: <345282@nixpkgs.nixlore.dev>
References: <345282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345282/commits/0f736cf05ebafa23eb795cdd181eb7312a81ca9f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbde/package.nix            | 34 +++++++++++++++++++
 pkgs/development/libraries/libbde/default.nix | 29 ----------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/li/libbde/package.nix
 delete mode 100644 pkgs/development/libraries/libbde/default.nix

diff --git a/pkgs/by-name/li/libbde/package.nix b/pkgs/by-name/li/libbde/package.nix
new file mode 100644
index 000000000000..20d509e93eee
--- /dev/null
+++ b/pkgs/by-name/li/libbde/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fuse,
+  ncurses,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libbde";
+  version = "20221031";
+
+  src = fetchurl {
+    url = "https://github.com/libyal/libbde/releases/download/${finalAttrs.version}/libbde-alpha-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-uMbwofboePCFWlxEOdRbZK7uZuj0MZC/qusWuu0Bm7g=";
+  };
+
+  buildInputs = [
+    fuse
+    ncurses
+    python3
+  ];
+
+  configureFlags = [ "--enable-python" ];
+
+  meta = {
+    description = "Library to access the BitLocker Drive Encryption (BDE) format";
+    homepage = "https://github.com/libyal/libbde/";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ eliasp ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/libbde/default.nix b/pkgs/development/libraries/libbde/default.nix
deleted file mode 100644
index 4bef9748701c..000000000000
--- a/pkgs/development/libraries/libbde/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, fuse
-, ncurses
-, python3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libbde";
-  version = "20221031";
-
-  src = fetchurl {
-    url = "https://github.com/libyal/libbde/releases/download/${version}/${pname}-alpha-${version}.tar.gz";
-    sha256 = "sha256-uMbwofboePCFWlxEOdRbZK7uZuj0MZC/qusWuu0Bm7g=";
-  };
-
-  buildInputs = [ fuse ncurses python3 ];
-
-  configureFlags = [ "--enable-python" ];
-
-  meta = with lib; {
-    description = "Library to access the BitLocker Drive Encryption (BDE) format";
-    homepage = "https://github.com/libyal/libbde/";
-    license = licenses.lgpl3;
-    maintainers = with maintainers; [ eliasp ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 131cca72e54e..604a460aa2bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20751,8 +20751,6 @@ with pkgs;
   libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
   libbassmix = (callPackage ../development/libraries/audio/libbass { }).bassmix;
 
-  libbde = callPackage ../development/libraries/libbde { };
-
   libbdplus = callPackage ../development/libraries/libbdplus { };
 
   libblockdev = callPackage ../development/libraries/libblockdev { };
