From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.salmon-mail: 3.2.0 -> 3.3.0
Date: Sat, 24 Aug 2024 02:05:47 +0000
Message-ID: <336915.patch.830a847c0c47@nixpkgs.nixlore.dev>
In-Reply-To: <336915@nixpkgs.nixlore.dev>
References: <336915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336915/commits/830a847c0c472262f8e671e9ec134008ed3f131d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moggers87/salmon/compare/refs/tags/3.2.0...3.3.0

Changelog: https://github.com/moggers87/salmon/blob/refs/tags/3.3.0/CHANGELOG.rst
---
 .../python-modules/salmon-mail/default.nix    | 44 ++++++++++---------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
index 02ed82ac640f..72df3f89e3b9 100644
--- a/pkgs/development/python-modules/salmon-mail/default.nix
+++ b/pkgs/development/python-modules/salmon-mail/default.nix
@@ -1,39 +1,45 @@
 {
-  stdenv,
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   dnspython,
   chardet,
-  lmtpd,
   python-daemon,
-  six,
   jinja2,
-  mock,
   click,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "salmon-mail";
-  version = "3.2.0";
-  format = "setuptools";
+  version = "3.3.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0q2m6xri1b7qv46rqpv2qfdgk2jvswj8lpaacnxwjna3m685fhfx";
+  src = fetchFromGitHub {
+    owner = "moggers87";
+    repo = "salmon";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ysBO/ridfy7YPoTsVwAxar9UvfM/qxrx2dp0EtDNLvE=";
   };
 
   nativeCheckInputs = [
     jinja2
-    mock
+    unittestCheckHook
   ];
-  propagatedBuildInputs = [
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     chardet
+    click
     dnspython
-    lmtpd
     python-daemon
-    six
-    click
+  ];
+
+  pythonImportsCheck = [
+    "salmon"
+    "salmon.handlers"
   ];
 
   # Darwin tests fail without this. See:
@@ -42,15 +48,13 @@ buildPythonPackage rec {
 
   # The tests use salmon executable installed by salmon itself so we need to add
   # that to PATH
-  checkPhase = ''
-    # tests fail and pytest is not supported
-    rm tests/server_tests.py
-    PATH=$out/bin:$PATH python setup.py test
+  preCheck = ''
+    export PATH=$out/bin:$PATH
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     homepage = "https://salmon-mail.readthedocs.org/";
+    changelog = "https://github.com/moggers87/salmon/blob/${src.rev}/CHANGELOG.rst";
     description = "Pythonic mail application server";
     mainProgram = "salmon";
     license = licenses.gpl3Only;
