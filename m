From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.rpy2: remove unneeded --replace usage
Date: Fri, 04 Jul 2025 14:14:43 +0000
Message-ID: <422428.patch.13ff16a2f34a@nixpkgs.nixlore.dev>
In-Reply-To: <422428@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428/commits/13ff16a2f34a609b9bdf824572044ab519f62867
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rpy2/default.nix           | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/rpy2/default.nix b/pkgs/development/python-modules/rpy2/default.nix
index 8a6a5fe9bcaa..85855b138444 100644
--- a/pkgs/development/python-modules/rpy2/default.nix
+++ b/pkgs/development/python-modules/rpy2/default.nix
@@ -1,19 +1,24 @@
 {
-  stdenv,
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   isPyPy,
+
   R,
-  libdeflate,
   rWrapper,
   rPackages,
+
+  libdeflate,
   pcre,
   xz,
   bzip2,
   zlib,
   zstd,
   icu,
+
+  setuptools,
+
   ipython,
   jinja2,
   pytz,
@@ -22,18 +27,20 @@
   cffi,
   tzlocal,
   simplegeneric,
+
   pytestCheckHook,
+
   extraRPackages ? [ ],
 }:
 
 buildPythonPackage rec {
-  version = "3.5.17";
-  format = "setuptools";
   pname = "rpy2";
+  version = "3.5.17";
+  pyproject = true;
 
   disabled = isPyPy;
   src = fetchPypi {
-    inherit version pname;
+    inherit pname version;
     hash = "sha256-2/8Iww89eRYZImI4WKWztoo/uo7hdH1q9BvEumjz1YI=";
   };
 
@@ -44,8 +51,7 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    substituteInPlace 'rpy2/rinterface_lib/embedded.py' --replace '@NIX_R_LIBS_SITE@' "$R_LIBS_SITE"
-    substituteInPlace 'requirements.txt' --replace 'pytest' ""
+    substituteInPlace 'rpy2/rinterface_lib/embedded.py' --replace-fail '@NIX_R_LIBS_SITE@' "$R_LIBS_SITE"
   '';
 
   buildInputs = [
@@ -77,7 +83,11 @@ buildPythonPackage rec {
     R # needed at setup time to detect R_HOME (alternatively set R_HOME explicitly)
   ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     ipython
     jinja2
     pytz
