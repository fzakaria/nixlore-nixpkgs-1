From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] libtheora: migrate to by-name
Date: Sat, 10 Aug 2024 22:36:15 +0000
Message-ID: <333784.patch.1327403cbe97@nixpkgs.nixlore.dev>
In-Reply-To: <333784@nixpkgs.nixlore.dev>
References: <333784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333784/commits/1327403cbe97566c648e22879850a5ed631c5a01
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libtheora/mingw-remove-export.patch    | 18 +++++++++
 pkgs/by-name/li/libtheora/package.nix         | 37 +++++++++++++++++++
 .../libraries/libtheora/default.nix           | 37 -------------------
 .../libtheora/mingw-remove-export.patch       | 18 ---------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/li/libtheora/mingw-remove-export.patch
 create mode 100644 pkgs/by-name/li/libtheora/package.nix
 delete mode 100644 pkgs/development/libraries/libtheora/default.nix
 delete mode 100644 pkgs/development/libraries/libtheora/mingw-remove-export.patch

diff --git a/pkgs/by-name/li/libtheora/mingw-remove-export.patch b/pkgs/by-name/li/libtheora/mingw-remove-export.patch
new file mode 100644
index 000000000000..bf0ffc07fc43
--- /dev/null
+++ b/pkgs/by-name/li/libtheora/mingw-remove-export.patch
@@ -0,0 +1,18 @@
+diff --git a/win32/xmingw32/libtheoradec-all.def b/win32/xmingw32/libtheoradec-all.def
+index 566eeb3..4a2e766 100644
+--- a/win32/xmingw32/libtheoradec-all.def
++++ b/win32/xmingw32/libtheoradec-all.def
+@@ -1,4 +1,3 @@
+-EXPORTS
+ ; Old alpha API
+ 	theora_version_string @ 1
+ 	theora_version_number @ 2
+diff --git a/win32/xmingw32/libtheoraenc-all.def b/win32/xmingw32/libtheoraenc-all.def
+index 36d2dad..d1da2f4 100644
+--- a/win32/xmingw32/libtheoraenc-all.def
++++ b/win32/xmingw32/libtheoraenc-all.def
+@@ -1,4 +1,3 @@
+-EXPORTS
+ ; Old alpha API
+ 	theora_encode_init @ 1
+ 	theora_encode_YUVin @ 2
diff --git a/pkgs/by-name/li/libtheora/package.nix b/pkgs/by-name/li/libtheora/package.nix
new file mode 100644
index 000000000000..d529c22c9f67
--- /dev/null
+++ b/pkgs/by-name/li/libtheora/package.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchurl, libogg, libvorbis, pkg-config, autoreconfHook, fetchpatch }:
+
+stdenv.mkDerivation rec {
+  pname = "libtheora";
+  version = "1.1.1";
+
+  src = fetchurl {
+    url = "https://downloads.xiph.org/releases/theora/${pname}-${version}.tar.gz";
+    sha256 = "0swiaj8987n995rc7hw0asvpwhhzpjiws8kr3s6r44bqqib2k5a0";
+  };
+
+  patches = [
+    # fix error in autoconf scripts
+    (fetchpatch {
+      url = "https://github.com/xiph/theora/commit/28cc6dbd9b2a141df94f60993256a5fca368fa54.diff";
+      sha256 = "16jqrq4h1b3krj609vbpzd5845cvkbh3mwmjrcdg35m490p19x9k";
+    })
+  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    ./mingw-remove-export.patch
+  ];
+
+  configureFlags = [ "--disable-examples" ];
+
+  outputs = [ "out" "dev" "devdoc" ];
+  outputDoc = "devdoc";
+
+  nativeBuildInputs = [ pkg-config autoreconfHook ];
+  propagatedBuildInputs = [ libogg libvorbis ];
+
+  meta = with lib; {
+    homepage = "https://www.theora.org/";
+    description = "Library for Theora, a free and open video compression format";
+    license = licenses.bsd3;
+    maintainers = [ ];
+    platforms = platforms.unix ++ platforms.windows;
+  };
+}
diff --git a/pkgs/development/libraries/libtheora/default.nix b/pkgs/development/libraries/libtheora/default.nix
deleted file mode 100644
index d529c22c9f67..000000000000
--- a/pkgs/development/libraries/libtheora/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchurl, libogg, libvorbis, pkg-config, autoreconfHook, fetchpatch }:
-
-stdenv.mkDerivation rec {
-  pname = "libtheora";
-  version = "1.1.1";
-
-  src = fetchurl {
-    url = "https://downloads.xiph.org/releases/theora/${pname}-${version}.tar.gz";
-    sha256 = "0swiaj8987n995rc7hw0asvpwhhzpjiws8kr3s6r44bqqib2k5a0";
-  };
-
-  patches = [
-    # fix error in autoconf scripts
-    (fetchpatch {
-      url = "https://github.com/xiph/theora/commit/28cc6dbd9b2a141df94f60993256a5fca368fa54.diff";
-      sha256 = "16jqrq4h1b3krj609vbpzd5845cvkbh3mwmjrcdg35m490p19x9k";
-    })
-  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
-    ./mingw-remove-export.patch
-  ];
-
-  configureFlags = [ "--disable-examples" ];
-
-  outputs = [ "out" "dev" "devdoc" ];
-  outputDoc = "devdoc";
-
-  nativeBuildInputs = [ pkg-config autoreconfHook ];
-  propagatedBuildInputs = [ libogg libvorbis ];
-
-  meta = with lib; {
-    homepage = "https://www.theora.org/";
-    description = "Library for Theora, a free and open video compression format";
-    license = licenses.bsd3;
-    maintainers = [ ];
-    platforms = platforms.unix ++ platforms.windows;
-  };
-}
diff --git a/pkgs/development/libraries/libtheora/mingw-remove-export.patch b/pkgs/development/libraries/libtheora/mingw-remove-export.patch
deleted file mode 100644
index bf0ffc07fc43..000000000000
--- a/pkgs/development/libraries/libtheora/mingw-remove-export.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/win32/xmingw32/libtheoradec-all.def b/win32/xmingw32/libtheoradec-all.def
-index 566eeb3..4a2e766 100644
---- a/win32/xmingw32/libtheoradec-all.def
-+++ b/win32/xmingw32/libtheoradec-all.def
-@@ -1,4 +1,3 @@
--EXPORTS
- ; Old alpha API
- 	theora_version_string @ 1
- 	theora_version_number @ 2
-diff --git a/win32/xmingw32/libtheoraenc-all.def b/win32/xmingw32/libtheoraenc-all.def
-index 36d2dad..d1da2f4 100644
---- a/win32/xmingw32/libtheoraenc-all.def
-+++ b/win32/xmingw32/libtheoraenc-all.def
-@@ -1,4 +1,3 @@
--EXPORTS
- ; Old alpha API
- 	theora_encode_init @ 1
- 	theora_encode_YUVin @ 2
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 235ca173d66e..1ff4f5f452dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22442,8 +22442,6 @@ with pkgs;
 
   libthai = callPackage ../development/libraries/libthai { };
 
-  libtheora = callPackage ../development/libraries/libtheora { };
-
   libthreadar = callPackage ../development/libraries/libthreadar { };
 
   libticables2 = callPackage ../development/libraries/libticables2 { };
