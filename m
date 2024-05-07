From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xml-tooling-c: migrate to by-name, reformat
Date: Tue, 07 May 2024 05:06:42 +0000
Message-ID: <309739.patch.1d4df115a857@nixpkgs.nixlore.dev>
In-Reply-To: <309739@nixpkgs.nixlore.dev>
References: <309739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309739/commits/1d4df115a85774b6b377685290f3f900b77803a5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xml-tooling-c/package.nix     | 49 +++++++++++++++++++
 .../libraries/xml-tooling-c/default.nix       | 28 -----------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/xm/xml-tooling-c/package.nix
 delete mode 100644 pkgs/development/libraries/xml-tooling-c/default.nix

diff --git a/pkgs/by-name/xm/xml-tooling-c/package.nix b/pkgs/by-name/xm/xml-tooling-c/package.nix
new file mode 100644
index 000000000000..439f7e64899b
--- /dev/null
+++ b/pkgs/by-name/xm/xml-tooling-c/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoreconfHook,
+  pkg-config,
+  boost,
+  curl,
+  openssl,
+  log4shib,
+  xercesc,
+  xml-security-c,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xml-tooling-c";
+  version = "3.2.4";
+
+  src = fetchgit {
+    url = "https://git.shibboleth.net/git/cpp-xmltooling.git";
+    rev = version;
+    sha256 = "sha256-FQ109ahOSWj3hvaxu1r/0FTpCuWaLgSEKM8NBio+wqU=";
+  };
+
+  buildInputs = [
+    boost
+    curl
+    openssl
+    log4shib
+    xercesc
+    xml-security-c
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.isDarwin) "-std=c++14";
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "A low-level library that provides a high level interface to XML processing for OpenSAML 2";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.sigmanificient ];
+  };
+}
diff --git a/pkgs/development/libraries/xml-tooling-c/default.nix b/pkgs/development/libraries/xml-tooling-c/default.nix
deleted file mode 100644
index 35e1b6708c56..000000000000
--- a/pkgs/development/libraries/xml-tooling-c/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchgit, autoreconfHook, pkg-config
-, boost, curl, openssl, log4shib, xercesc, xml-security-c
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xml-tooling-c";
-  version = "3.2.4";
-
-  src = fetchgit {
-    url = "https://git.shibboleth.net/git/cpp-xmltooling.git";
-    rev = version;
-    sha256 = "sha256-FQ109ahOSWj3hvaxu1r/0FTpCuWaLgSEKM8NBio+wqU=";
-  };
-
-  buildInputs = [ boost curl openssl log4shib xercesc xml-security-c ];
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.isDarwin) "-std=c++14";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "A low-level library that provides a high level interface to XML processing for OpenSAML 2";
-    platforms   = platforms.unix;
-    license     = licenses.asl20;
-    maintainers = [ maintainers.sigmanificient ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 445ae1120707..ef16241acb0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25052,8 +25052,6 @@ with pkgs;
 
   xml-security-c = callPackage ../development/libraries/xml-security-c { };
 
-  xml-tooling-c = callPackage ../development/libraries/xml-tooling-c { };
-
   xlslib = callPackage ../development/libraries/xlslib { };
 
   xsimd = callPackage ../development/libraries/xsimd { };
