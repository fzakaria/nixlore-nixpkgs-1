From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openwebrx: 1.2.2 -> 1.2.82, switch to github.com/luarvique fork
Date: Thu, 24 Apr 2025 20:57:07 +0000
Message-ID: <401555.patch.e37db38267f9@nixpkgs.nixlore.dev>
In-Reply-To: <401555@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555/commits/e37db38267f914aee9929904905d231acc269c6d
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/openwebrx/default.nix | 27 ++++++-----
 pkgs/by-name/cs/csdr/package.nix              | 10 ++--
 pkgs/by-name/cs/csdreti/package.nix           | 40 ++++++++++++++++
 .../python-modules/pycsdr/default.nix         | 12 ++---
 .../python-modules/pycsdreti/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 7 files changed, 117 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/cs/csdreti/package.nix
 create mode 100644 pkgs/development/python-modules/pycsdreti/default.nix

diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
index b22e3dd4236f..b7631ff03684 100644
--- a/pkgs/applications/radio/openwebrx/default.nix
+++ b/pkgs/applications/radio/openwebrx/default.nix
@@ -12,7 +12,9 @@
   rtl-sdr,
   soapysdr-with-plugins,
   csdr,
+  csdreti,
   pycsdr,
+  pycsdreti,
   pydigiham,
   direwolf,
   sox,
@@ -49,13 +51,13 @@ let
 
   owrx_connector = stdenv.mkDerivation rec {
     pname = "owrx_connector";
-    version = "0.6.0";
+    version = "0.6.5";
 
     src = fetchFromGitHub {
-      owner = "jketterl";
+      owner = "luarvique";
       repo = pname;
-      rev = version;
-      sha256 = "sha256-1H0TJ8QN3b6Lof5TWvyokhCeN+dN7ITwzRvEo2X8OWc=";
+      rev = "870285269143048f850151346980942a12ccf24b";
+      sha256 = "sha256-e0VEv9t4gVDxJEbDJm1aKSJeqlmhT/QimC3x4JJ6ke8=";
     };
 
     nativeBuildInputs = [
@@ -72,7 +74,7 @@ let
     ];
 
     meta = with lib; {
-      homepage = "https://github.com/jketterl/owrx_connector";
+      homepage = "https://github.com/luarvique/owrx_connector";
       description = "Set of connectors that are used by OpenWebRX to interface with SDR hardware";
       license = licenses.gpl3Only;
       platforms = platforms.unix;
@@ -83,20 +85,21 @@ let
 in
 buildPythonApplication rec {
   pname = "openwebrx";
-  version = "1.2.2";
+  version = "1.2.82";
   format = "setuptools";
-
   src = fetchFromGitHub {
-    owner = "jketterl";
-    repo = pname;
-    rev = version;
-    hash = "sha256-i3Znp5Sxs/KtJazHh2v9/2P+3cEocWB5wIpF7E4pK9s=";
+    owner = "luarvique";
+    repo = "openwebrx";
+    rev = "0e13d5f290430d127cf0accd4e3c29e7435ee645";
+    hash = "sha256-fwU1aMsjMMiq3zffFs8tksnR5bhTdeoeDQTaaLM0p7M=";
   };
 
   propagatedBuildInputs = [
     setuptools
     csdr
+    csdreti
     pycsdr
+    pycsdreti
     pydigiham
     js8py
     soapysdr-with-plugins
@@ -118,7 +121,7 @@ buildPythonApplication rec {
   };
 
   meta = with lib; {
-    homepage = "https://github.com/jketterl/openwebrx";
+    homepage = "https://github.com/luarvique/openwebrx";
     description = "Simple DSP library and command-line tool for Software Defined Radio";
     mainProgram = "openwebrx";
     license = licenses.gpl3Only;
diff --git a/pkgs/by-name/cs/csdr/package.nix b/pkgs/by-name/cs/csdr/package.nix
index 9e581fa2c077..3e2b4beb3373 100644
--- a/pkgs/by-name/cs/csdr/package.nix
+++ b/pkgs/by-name/cs/csdr/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "csdr";
-  version = "0.18.2";
+  version = "0.18.29";
 
   src = fetchFromGitHub {
-    owner = "jketterl";
+    owner = "luarvique";
     repo = "csdr";
-    rev = version;
-    sha256 = "sha256-LdVzeTTIvDQIXRdcz/vpQu/fUgtE8nx1kIEfoiwxrUg=";
+    rev = "a10bd230fc42f71a0736a82b5e7997674923a5ea";
+    hash = "sha256-eutqE8tc6/6oLDGZ+AVw0A1Sy3zg+ModtP9e9H4anFM=";
   };
 
   postPatch = ''
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/jketterl/csdr";
+    homepage = "https://github.com/luarvique/csdr";
     description = "Simple DSP library and command-line tool for Software Defined Radio";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
diff --git a/pkgs/by-name/cs/csdreti/package.nix b/pkgs/by-name/cs/csdreti/package.nix
new file mode 100644
index 000000000000..02a17917fd7d
--- /dev/null
+++ b/pkgs/by-name/cs/csdreti/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  csdr,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "csdreit";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "luarvique";
+    repo = "csdr-eti";
+    rev = "a52651366276c382fbe87131d44c37642de65e7f";
+    hash = "sha256-AozYR19jr6v2V3UPZ4U+cXdU7uVN/lvWYicz0lA3mpY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    csdr
+  ];
+
+  hardeningDisable = lib.optional stdenv.isAarch64 "format";
+
+  meta = with lib; {
+    homepage = "https://github.com/luarvique/csdreti";
+    description = "A simple DSP library and command-line tool for Software Defined Radio";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin;
+    maintainers = teams.c3d2.members ++ [ maintainers.mafo ];
+  };
+}
diff --git a/pkgs/development/python-modules/pycsdr/default.nix b/pkgs/development/python-modules/pycsdr/default.nix
index cdac5ed055c1..aea5577f0ce6 100644
--- a/pkgs/development/python-modules/pycsdr/default.nix
+++ b/pkgs/development/python-modules/pycsdr/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pycsdr";
-  version = "0.18.0";
   format = "setuptools";
 
+  version = "0.18.29";
   src = fetchFromGitHub {
-    owner = "jketterl";
+    owner = "luarvique";
     repo = "pycsdr";
-    rev = version;
-    hash = "sha256-OyfcXCcbvOOhBUkbAba3ayPzpH5z2nJWHbR6GcrCMy8=";
+    rev = "7cfc6089305b054a5c0c8db404d3cb3ebbcb4513";
+    hash = "sha256-I43hmOZagzqXE45gUszi/nAWHL/cp2kE//knNIXJnyU=";
   };
 
   propagatedBuildInputs = [ csdr ];
@@ -23,8 +23,8 @@ buildPythonPackage rec {
   doCheck = false;
   pythonImportsCheck = [ "pycsdr" ];
 
-  meta = {
-    homepage = "https://github.com/jketterl/pycsdr";
+  meta = with lib; {
+    homepage = "https://github.com/luarvique/pycsdr";
     description = "Bindings for the csdr library";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.c3d2 ];
diff --git a/pkgs/development/python-modules/pycsdreti/default.nix b/pkgs/development/python-modules/pycsdreti/default.nix
new file mode 100644
index 000000000000..8dd7099696f3
--- /dev/null
+++ b/pkgs/development/python-modules/pycsdreti/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  csdreti,
+  pycsdr,
+  fftw,
+}:
+
+buildPythonPackage rec {
+  pname = "pycsdreti";
+  version = "0.1.0-dev";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "luarvique";
+    repo = "pycsdr-eti";
+    rev = "0bd15e1af1f8f232a2c8e9c4b623e146066113bb";
+    hash = "sha256-oQWbBfrX0y5jAy2c4RZJ1aQllKEJPpoFZhCLkC5Zg2w=";
+  };
+
+  propagatedBuildInputs = [
+    fftw
+    csdreti
+  ];
+  buildInputs = [
+    pycsdr
+    setuptools
+  ];
+
+  # make pycsdr header files available
+  preBuild = ''
+    ln -s ${pycsdr}/include/${python.libPrefix}/pycsdr src/pycsdr
+  '';
+
+  # has no tests
+  doCheck = false;
+  pythonImportsCheck = [ "pycsdr" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/luarvique/pycsdr-eti";
+    description = "bindings for the csdreti library";
+    license = licenses.gpl3Only;
+    maintainers = teams.c3d2.members ++ [ maintainers.mafo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f64bfcdaa731..3f15d2fac20f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9053,6 +9053,7 @@ with pkgs;
       buildPythonApplication
       setuptools
       pycsdr
+      pycsdreti
       pydigiham
       ;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fa6ef406990..350b1904f400 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12579,6 +12579,8 @@ self: super: with self; {
 
   pycsspeechtts = callPackage ../development/python-modules/pycsspeechtts { };
 
+  pycsdreti = callPackage ../development/python-modules/pycsdreti { };
+
   pyct = callPackage ../development/python-modules/pyct { };
 
   pyctr = callPackage ../development/python-modules/pyctr { };
