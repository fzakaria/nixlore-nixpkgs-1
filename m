From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python312Packages.gpgme: build out of tree
Date: Tue, 31 Dec 2024 14:36:52 +0000
Message-ID: <369690.patch.d7a76bb8ed6f@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690/commits/d7a76bb8ed6f939b15ca087219dc877f9772122f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29c88a0ce64fed33d93d02605c8420ff42d570ee)
---
 pkgs/development/libraries/gpgme/default.nix  | 37 +++-----------
 .../libraries/gpgme/python313-support.patch   | 13 -----
 .../python-modules/gpgme/default.nix          | 51 +++++++++++++++++++
 .../gpgme/python313-support.patch             | 13 +++++
 pkgs/top-level/python-packages.nix            |  7 ++-
 5 files changed, 73 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/libraries/gpgme/python313-support.patch
 create mode 100644 pkgs/development/python-modules/gpgme/default.nix
 create mode 100644 pkgs/development/python-modules/gpgme/python313-support.patch

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index ee2003a393bc..58dccbfa2375 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -10,12 +10,9 @@
   pth,
   libassuan,
   which,
-  ncurses,
   texinfo,
   buildPackages,
   qtbase ? null,
-  pythonSupport ? false,
-  swig ? null,
   # only for passthru.tests
   libsForQt5,
   qt6Packages,
@@ -41,8 +38,6 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Support Python 3.13
-    ./python313-support.patch
     # Fix a test after disallowing compressed signatures in gpg (PR #180336)
     ./test_t-verify_double-plaintext.patch
     # Don't use deprecated LFS64 APIs (removed in musl 1.2.4)
@@ -50,31 +45,12 @@ stdenv.mkDerivation rec {
     ./LFS64.patch
   ];
 
-  postPatch = ''
-    # autoconf's beta detection requires a git repo to work
-    # and otherwise appends -unknown to the version number used in the python package which pip stumbles upon
-    substituteInPlace autogen.sh \
-      --replace-fail 'tmp="-unknown"' 'tmp=""'
-  '';
-
-  nativeBuildInputs =
-    [
-      autoreconfHook
-      gnupg
-      pkg-config
-      texinfo
-    ]
-    ++ lib.optionals pythonSupport [
-      python3.pythonOnBuildForHost
-      python3.pkgs.pip
-      python3.pkgs.setuptools
-      python3.pkgs.wheel
-      ncurses
-      swig
-      which
-    ];
-
-  buildInputs = lib.optionals pythonSupport [ python3 ];
+  nativeBuildInputs = [
+    autoreconfHook
+    gnupg
+    pkg-config
+    texinfo
+  ];
 
   propagatedBuildInputs = [
     glib
@@ -95,7 +71,6 @@ stdenv.mkDerivation rec {
       "--with-libgpg-error-prefix=${libgpg-error.dev}"
       "--with-libassuan-prefix=${libassuan.dev}"
     ]
-    ++ lib.optional pythonSupport "--enable-languages=python"
     # Tests will try to communicate with gpg-agent instance via a UNIX socket
     # which has a path length limit. Nix on darwin is using a build directory
     # that already has quite a long path and the resulting socket path doesn't
diff --git a/pkgs/development/libraries/gpgme/python313-support.patch b/pkgs/development/libraries/gpgme/python313-support.patch
deleted file mode 100644
index d314ad329d19..000000000000
--- a/pkgs/development/libraries/gpgme/python313-support.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 7eef3523..b8e7d274 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -614,7 +614,7 @@ if test "$found_py" = "1"; then
- 	if test "$found_py" = "1" -o "$found_py3" = "1"; then
- 	  # Reset everything, so that we can look for another Python.
-           m4_foreach([mym4pythonver],
--                     [[2.7],[3.6],[3.8],[3.9],[3.10],[3.11],[3.12],[all]],
-+                     [[2.7],[3.6],[3.8],[3.9],[3.10],[3.11],[3.12],[3.13],[all]],
-            [unset PYTHON
- 	    unset PYTHON_VERSION
- 	    unset PYTHON_CPPFLAGS
diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
new file mode 100644
index 000000000000..18604bf1d535
--- /dev/null
+++ b/pkgs/development/python-modules/gpgme/default.nix
@@ -0,0 +1,51 @@
+{
+  buildPythonPackage,
+  gpgme,
+  lib,
+  setuptools,
+  swig,
+}:
+
+buildPythonPackage {
+  pname = "gpgme";
+  inherit (gpgme) version src;
+  pyproject = true;
+
+  patches = gpgme.patches or [ ] ++ [
+    ./python313-support.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace lang/python/setup.py.in \
+      --replace-fail "gpgme_h = '''" "gpgme_h = '${lib.getDev gpgme}/include/gpgme.h'"
+  '';
+
+  configureFlags = gpgme.configureFlags ++ [
+    "--enable-languages=python"
+  ];
+
+  postConfigure = "
+    cd lang/python
+  ";
+
+  preBuild = ''
+    make copystamp
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    swig
+  ];
+
+  buildInputs = [
+    gpgme
+  ];
+
+  pythonImportsCheck = [ "gpg" ];
+
+  meta = gpgme.meta // {
+    description = "Python bindings to the GPGME API of the GnuPG cryptography library";
+    homepage = "https://dev.gnupg.org/source/gpgme/browse/master/lang/python/";
+  };
+}
diff --git a/pkgs/development/python-modules/gpgme/python313-support.patch b/pkgs/development/python-modules/gpgme/python313-support.patch
new file mode 100644
index 000000000000..d314ad329d19
--- /dev/null
+++ b/pkgs/development/python-modules/gpgme/python313-support.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 7eef3523..b8e7d274 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -614,7 +614,7 @@ if test "$found_py" = "1"; then
+ 	if test "$found_py" = "1" -o "$found_py3" = "1"; then
+ 	  # Reset everything, so that we can look for another Python.
+           m4_foreach([mym4pythonver],
+-                     [[2.7],[3.6],[3.8],[3.9],[3.10],[3.11],[3.12],[all]],
++                     [[2.7],[3.6],[3.8],[3.9],[3.10],[3.11],[3.12],[3.13],[all]],
+            [unset PYTHON
+ 	    unset PYTHON_VERSION
+ 	    unset PYTHON_CPPFLAGS
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07b7f355e09b..3bdbc175b99f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5411,10 +5411,9 @@ self: super: with self; {
 
   gplaycli = callPackage ../development/python-modules/gplaycli { };
 
-  gpgme = toPythonModule (pkgs.gpgme.override {
-    pythonSupport = true;
-    python3 = python;
-  });
+  gpgme = callPackage ../development/python-modules/gpgme {
+    inherit (pkgs) gpgme;
+  };
 
   gphoto2 = callPackage ../development/python-modules/gphoto2 { };
 
