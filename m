From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] fcgi: migrate to pkgs/by-name
Date: Mon, 27 May 2024 02:20:31 +0000
Message-ID: <314981.patch.51e3fdb1926f@nixpkgs.nixlore.dev>
In-Reply-To: <314981@nixpkgs.nixlore.dev>
References: <314981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314981/commits/51e3fdb1926f4eacd926c115a79ff2df801dd399
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcgi/gcc-4.4.diff            | 12 ++++++++++
 pkgs/by-name/fc/fcgi/package.nix             | 25 ++++++++++++++++++++
 pkgs/development/libraries/fcgi/default.nix  | 25 --------------------
 pkgs/development/libraries/fcgi/gcc-4.4.diff | 12 ----------
 pkgs/top-level/all-packages.nix              |  2 --
 5 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcgi/gcc-4.4.diff
 create mode 100644 pkgs/by-name/fc/fcgi/package.nix
 delete mode 100644 pkgs/development/libraries/fcgi/default.nix
 delete mode 100644 pkgs/development/libraries/fcgi/gcc-4.4.diff

diff --git a/pkgs/by-name/fc/fcgi/gcc-4.4.diff b/pkgs/by-name/fc/fcgi/gcc-4.4.diff
new file mode 100644
index 000000000000..c6806c12c067
--- /dev/null
+++ b/pkgs/by-name/fc/fcgi/gcc-4.4.diff
@@ -0,0 +1,12 @@
+diff --git a/libfcgi/fcgio.cpp b/libfcgi/fcgio.cpp
+index 95e28ca..a7eda0e 100644
+--- a/libfcgi/fcgio.cpp
++++ b/libfcgi/fcgio.cpp
+@@ -23,6 +23,7 @@
+ #endif
+ 
+ #include <limits.h>
++#include <cstdio>
+ #include "fcgio.h"
+ 
+ using std::streambuf;
diff --git a/pkgs/by-name/fc/fcgi/package.nix b/pkgs/by-name/fc/fcgi/package.nix
new file mode 100644
index 000000000000..d59fac5ff4dc
--- /dev/null
+++ b/pkgs/by-name/fc/fcgi/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "fcgi";
+  version = "2.4.2";
+
+  src = fetchFromGitHub {
+    owner = "FastCGI-Archives";
+    repo = "fcgi2";
+    rev = version;
+    sha256 = "1jhz6jfwv5kawa8kajvg18nfwc1b30f38zc0lggszd1vcmrwqkz1";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  postInstall = "ln -s . $out/include/fastcgi";
+
+  meta = with lib; {
+    description = "Language independent, scalable, open extension to CG";
+    homepage = "https://fastcgi-archives.github.io/"; # Formerly http://www.fastcgi.com/
+    license = "FastCGI see LICENSE.TERMS";
+    mainProgram = "cgi-fcgi";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/fcgi/default.nix b/pkgs/development/libraries/fcgi/default.nix
deleted file mode 100644
index d59fac5ff4dc..000000000000
--- a/pkgs/development/libraries/fcgi/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
-
-stdenv.mkDerivation rec {
-  pname = "fcgi";
-  version = "2.4.2";
-
-  src = fetchFromGitHub {
-    owner = "FastCGI-Archives";
-    repo = "fcgi2";
-    rev = version;
-    sha256 = "1jhz6jfwv5kawa8kajvg18nfwc1b30f38zc0lggszd1vcmrwqkz1";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  postInstall = "ln -s . $out/include/fastcgi";
-
-  meta = with lib; {
-    description = "Language independent, scalable, open extension to CG";
-    homepage = "https://fastcgi-archives.github.io/"; # Formerly http://www.fastcgi.com/
-    license = "FastCGI see LICENSE.TERMS";
-    mainProgram = "cgi-fcgi";
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/fcgi/gcc-4.4.diff b/pkgs/development/libraries/fcgi/gcc-4.4.diff
deleted file mode 100644
index c6806c12c067..000000000000
--- a/pkgs/development/libraries/fcgi/gcc-4.4.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/libfcgi/fcgio.cpp b/libfcgi/fcgio.cpp
-index 95e28ca..a7eda0e 100644
---- a/libfcgi/fcgio.cpp
-+++ b/libfcgi/fcgio.cpp
-@@ -23,6 +23,7 @@
- #endif
- 
- #include <limits.h>
-+#include <cstdio>
- #include "fcgio.h"
- 
- using std::streambuf;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 195e47cee8c1..6b76fb8871f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20456,8 +20456,6 @@ with pkgs;
 
   fb303 = darwin.apple_sdk_11_0.callPackage ../development/libraries/fb303 { };
 
-  fcgi = callPackage ../development/libraries/fcgi { };
-
   fcl = callPackage ../development/libraries/fcl { };
 
   febio = callPackage ../development/libraries/febio { };
