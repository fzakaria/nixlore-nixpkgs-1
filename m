From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fava: modernize
Date: Fri, 26 Jul 2024 00:54:58 +0000
Message-ID: <330043.patch.248a1649a56c@nixpkgs.nixlore.dev>
In-Reply-To: <330043@nixpkgs.nixlore.dev>
References: <330043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330043/commits/248a1649a56c7087fe817c918e61999b900bc879
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index d08abeb95e06..e07cde3137d6 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -1,22 +1,27 @@
-{ lib, python3Packages, fetchPypi }:
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "fava";
   version = "1.28";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-sWHVkR0/0VMGzH5OMxOCK4usf7G0odzMtr82ESRQhrk=";
   };
 
-  nativeBuildInputs = with python3Packages; [ setuptools-scm ];
   postPatch = ''
     substituteInPlace tests/test_cli.py \
       --replace-fail '"fava"' '"${placeholder "out"}/bin/fava"'
   '';
 
-  propagatedBuildInputs = with python3Packages; [
+  build-system = [ python3Packages.setuptools-scm ];
+
+  dependencies = with python3Packages; [
     babel
     beancount
     cheroot
@@ -32,14 +37,7 @@ python3Packages.buildPythonApplication rec {
     watchfiles
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'setuptools_scm>=8.0' 'setuptools_scm'
-  '';
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   preCheck = ''
     export HOME=$TEMPDIR
