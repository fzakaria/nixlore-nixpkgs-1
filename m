From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/35] webfs: move to by-name
Date: Thu, 25 Jul 2024 20:39:39 +0000
Message-ID: <329997.patch.8b6aed7ed3df@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/8b6aed7ed3df0a720fa58d2ba3287505f9ca048c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webfs/ls.c.patch    | 13 +++++++++++
 pkgs/by-name/we/webfs/package.nix   | 35 +++++++++++++++++++++++++++++
 pkgs/servers/http/webfs/default.nix | 35 -----------------------------
 pkgs/servers/http/webfs/ls.c.patch  | 13 -----------
 pkgs/top-level/all-packages.nix     |  2 --
 5 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/we/webfs/ls.c.patch
 create mode 100644 pkgs/by-name/we/webfs/package.nix
 delete mode 100644 pkgs/servers/http/webfs/default.nix
 delete mode 100644 pkgs/servers/http/webfs/ls.c.patch

diff --git a/pkgs/by-name/we/webfs/ls.c.patch b/pkgs/by-name/we/webfs/ls.c.patch
new file mode 100644
index 000000000000..78b83b725887
--- /dev/null
+++ b/pkgs/by-name/we/webfs/ls.c.patch
@@ -0,0 +1,13 @@
+# Source: homebrew
+# https://raw.githubusercontent.com/Homebrew/patches/0518a6d1/webfs/patch-ls.c
+--- ./ls.c.orig	Fri Oct 15 14:20:50 2004
++++ ./ls.c	Fri Oct 15 14:21:13 2004
+@@ -160,7 +160,7 @@
+     return buf;
+ }
+ 
+-#if !defined(__FreeBSD__) && !defined(__OpenBSD__)
++#if !defined(__FreeBSD__) && !defined(__OpenBSD__) && !defined(__APPLE__)
+ static void strmode(mode_t mode, char *dest)
+ {
+     static const char *rwx[] = {
diff --git a/pkgs/by-name/we/webfs/package.nix b/pkgs/by-name/we/webfs/package.nix
new file mode 100644
index 000000000000..e8552b4b57c3
--- /dev/null
+++ b/pkgs/by-name/we/webfs/package.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchurl, openssl }:
+let
+  # Let's not pull the whole apache httpd package
+  mime_file = fetchurl {
+    url = "https://raw.githubusercontent.com/apache/httpd/906e419c1f703360e2e8ec077b393347f993884f/docs/conf/mime.types";
+    sha256 = "ef972fc545cbff4c0daa2b2e6b440859693b3c10435ee90f10fa6fffad800c16";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "webfs";
+  version = "1.21";
+
+  src = fetchurl {
+    url = "https://www.kraxel.org/releases/webfs/${pname}-${version}.tar.gz";
+    sha256 = "98c1cb93473df08e166e848e549f86402e94a2f727366925b1c54ab31064a62a";
+  };
+
+  patches = [ ./ls.c.patch ];
+
+  buildInputs = [ openssl ];
+
+  makeFlags = [
+    "mimefile=${mime_file}"
+    "prefix=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "HTTP server for purely static content";
+    homepage    = "http://linux.bytesex.org/misc/webfs.html";
+    license     = licenses.gpl2Plus;
+    platforms   = platforms.all;
+    maintainers = with maintainers; [ zimbatm ];
+    mainProgram = "webfsd";
+  };
+}
diff --git a/pkgs/servers/http/webfs/default.nix b/pkgs/servers/http/webfs/default.nix
deleted file mode 100644
index e8552b4b57c3..000000000000
--- a/pkgs/servers/http/webfs/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchurl, openssl }:
-let
-  # Let's not pull the whole apache httpd package
-  mime_file = fetchurl {
-    url = "https://raw.githubusercontent.com/apache/httpd/906e419c1f703360e2e8ec077b393347f993884f/docs/conf/mime.types";
-    sha256 = "ef972fc545cbff4c0daa2b2e6b440859693b3c10435ee90f10fa6fffad800c16";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "webfs";
-  version = "1.21";
-
-  src = fetchurl {
-    url = "https://www.kraxel.org/releases/webfs/${pname}-${version}.tar.gz";
-    sha256 = "98c1cb93473df08e166e848e549f86402e94a2f727366925b1c54ab31064a62a";
-  };
-
-  patches = [ ./ls.c.patch ];
-
-  buildInputs = [ openssl ];
-
-  makeFlags = [
-    "mimefile=${mime_file}"
-    "prefix=$(out)"
-  ];
-
-  meta = with lib; {
-    description = "HTTP server for purely static content";
-    homepage    = "http://linux.bytesex.org/misc/webfs.html";
-    license     = licenses.gpl2Plus;
-    platforms   = platforms.all;
-    maintainers = with maintainers; [ zimbatm ];
-    mainProgram = "webfsd";
-  };
-}
diff --git a/pkgs/servers/http/webfs/ls.c.patch b/pkgs/servers/http/webfs/ls.c.patch
deleted file mode 100644
index 78b83b725887..000000000000
--- a/pkgs/servers/http/webfs/ls.c.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-# Source: homebrew
-# https://raw.githubusercontent.com/Homebrew/patches/0518a6d1/webfs/patch-ls.c
---- ./ls.c.orig	Fri Oct 15 14:20:50 2004
-+++ ./ls.c	Fri Oct 15 14:21:13 2004
-@@ -160,7 +160,7 @@
-     return buf;
- }
- 
--#if !defined(__FreeBSD__) && !defined(__OpenBSD__)
-+#if !defined(__FreeBSD__) && !defined(__OpenBSD__) && !defined(__APPLE__)
- static void strmode(mode_t mode, char *dest)
- {
-     static const char *rwx[] = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f211ae64da57..ce4831c4b39d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39662,8 +39662,6 @@ with pkgs;
 
   wcalc = callPackage ../applications/misc/wcalc { };
 
-  webfs = callPackage ../servers/http/webfs { };
-
   webkit2-sharp = callPackage ../development/libraries/webkit2-sharp {  };
 
   websocketd = callPackage ../applications/networking/websocketd { };
