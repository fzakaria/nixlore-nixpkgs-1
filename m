From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] poco: 1.13.3 -> 1.14.1
Date: Mon, 30 Dec 2024 06:28:36 +0000
Message-ID: <369312.patch.8222a3c2f7e8@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312/commits/8222a3c2f7e8d0cbc1eadea405ddd94037d87a45
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/pocoproject/poco/releases/tag/poco-1.14.0-release
- https://github.com/pocoproject/poco/releases/tag/poco-1.14.1-release
---
 ...nternal-pcre-files-for-static-builds.patch | 23 +++++++++++++++++++
 pkgs/by-name/po/poco/package.nix              | 18 +++++++++++----
 2 files changed, 37 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/po/poco/disable-internal-pcre-files-for-static-builds.patch

diff --git a/pkgs/by-name/po/poco/disable-internal-pcre-files-for-static-builds.patch b/pkgs/by-name/po/poco/disable-internal-pcre-files-for-static-builds.patch
new file mode 100644
index 000000000000..bdc57a6ce8e3
--- /dev/null
+++ b/pkgs/by-name/po/poco/disable-internal-pcre-files-for-static-builds.patch
@@ -0,0 +1,23 @@
+diff --git a/Foundation/CMakeLists.txt b/Foundation/CMakeLists.txt
+index d5f3b267d..dfaf99a10 100644
+--- a/Foundation/CMakeLists.txt
++++ b/Foundation/CMakeLists.txt
+@@ -31,11 +31,13 @@ if(POCO_UNBUNDLED)
+ 	find_package(ZLIB REQUIRED)
+ 	find_package(Utf8Proc REQUIRED)
+
+-	#HACK: Unicode.cpp requires functions from these files. The can't be taken from the library
+-	POCO_SOURCES(SRCS RegExp
+-		src/pcre2_ucd.c
+-		src/pcre2_tables.c
+-	)
++    if(NOT POCO_STATIC AND BUILD_SHARED_LIBS)
++    	#HACK: Unicode.cpp requires functions from these files. The can't be taken from the library
++    	POCO_SOURCES(SRCS RegExp
++    		src/pcre2_ucd.c
++    		src/pcre2_tables.c
++        )
++    endif()
+
+ else()
+ 	# pcre2
diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index 86a8eba7aff3..3f1c71b53514 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -10,18 +10,19 @@
   sqlite,
   openssl,
   unixODBC,
+  utf8proc,
   libmysqlclient,
 }:
 
 stdenv.mkDerivation rec {
   pname = "poco";
 
-  version = "1.13.3";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "pocoproject";
     repo = "poco";
-    sha256 = "sha256-ryBQjzg1DyYd/LBZzjHxq8m/7ZXRSKNNGRkIII0eHK0=";
+    hash = "sha256-acq2eja61sH/QHwMPmiDNns2jvXRTk0se/tHj9XRSiU=";
     rev = "poco-${version}-release";
   };
 
@@ -32,8 +33,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     unixODBC
+    utf8proc
     libmysqlclient
   ];
+
   propagatedBuildInputs = [
     zlib
     pcre2
@@ -50,8 +53,15 @@ stdenv.mkDerivation rec {
   MYSQL_DIR = libmysqlclient;
   MYSQL_INCLUDE_DIR = "${MYSQL_DIR}/include/mysql";
 
-  configureFlags = [
-    "--unbundled"
+  cmakeFlags = [
+    # use nix provided versions of sqlite, zlib, pcre, expat, ... instead of bundled versions
+    "-DPOCO_UNBUNDLED=ON"
+  ];
+
+  patches = [
+    # poco builds its own version of pcre, disable it for static builds
+    # https://github.com/pocoproject/poco/issues/4871
+    ./disable-internal-pcre-files-for-static-builds.patch
   ];
 
   postFixup = ''
