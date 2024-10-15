From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] mycli: modernize
Date: Tue, 15 Oct 2024 16:46:00 +0000
Message-ID: <348827.patch.3ea55e93ca1b@nixpkgs.nixlore.dev>
In-Reply-To: <348827@nixpkgs.nixlore.dev>
References: <348827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348827/commits/3ea55e93ca1b4cbfa16e83cd72f0d9cb4c8b402a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/mycli/default.nix | 64 +++++++++++++++---------------
 1 file changed, 31 insertions(+), 33 deletions(-)

diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
index 61d3a84f1095..41920ba2b280 100644
--- a/pkgs/tools/admin/mycli/default.nix
+++ b/pkgs/tools/admin/mycli/default.nix
@@ -1,14 +1,13 @@
-{ lib
-, python3
-, fetchPypi
-, glibcLocales
+{
+  fetchPypi,
+  lib,
+  python3Packages,
 }:
 
-with python3.pkgs;
-
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "mycli";
   version = "1.27.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -19,40 +18,39 @@ buildPythonApplication rec {
     "sqlparse"
   ];
 
-  propagatedBuildInputs = [
-    cli-helpers
-    click
-    configobj
-    importlib-resources
-    paramiko
-    prompt-toolkit
-    pyaes
-    pycrypto
-    pygments
-    pymysql
-    pyperclip
-    sqlglot
-    sqlparse
+  build-system = with python3Packages; [
+    setuptools
   ];
 
-  nativeCheckInputs = [ pytestCheckHook glibcLocales ];
+  dependencies =
+    with python3Packages;
+    [
+      cli-helpers
+      click
+      configobj
+      cryptography
+      paramiko
+      prompt-toolkit
+      pyaes
+      pygments
+      pymysql
+      pyperclip
+      sqlglot
+      sqlparse
+    ]
+    ++ cli-helpers.optional-dependencies.styles;
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
   preCheck = ''
-    export HOME=.
-    export LC_ALL="en_US.UTF-8"
+    export HOME="$(mktemp -d)"
   '';
 
   disabledTestPaths = [
     "mycli/packages/paramiko_stub/__init__.py"
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "cryptography == 36.0.2" "cryptography"
-  '';
-
-  meta = with lib; {
-    inherit version;
+  meta = {
     description = "Command-line interface for MySQL";
     mainProgram = "mycli";
     longDescription = ''
@@ -60,7 +58,7 @@ buildPythonApplication rec {
       syntax highlighting.
     '';
     homepage = "http://mycli.net";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ jojosch ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jojosch ];
   };
 }
