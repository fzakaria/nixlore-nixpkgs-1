From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] python312Packages.zope-testrunner: 6.4 -> 6.6.1
Date: Mon, 30 Dec 2024 09:22:54 +0000
Message-ID: <369331.patch.121c452051bf@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/121c452051bf32413be5e954a6b91be2bbc15bac
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zopefoundation/zope.testrunner/blob/6.6.1/CHANGES.rst
---
 .../zope-testrunner/default.nix               | 40 ++++++++++++-------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/zope-testrunner/default.nix b/pkgs/development/python-modules/zope-testrunner/default.nix
index fbc82b59f7bd..85ef9af02889 100644
--- a/pkgs/development/python-modules/zope-testrunner/default.nix
+++ b/pkgs/development/python-modules/zope-testrunner/default.nix
@@ -1,36 +1,48 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   zope-interface,
   zope-exceptions,
-  zope-testing,
-  six,
 }:
 
 buildPythonPackage rec {
-  pname = "zope.testrunner";
-  version = "6.6";
+  pname = "zope-testrunner";
+  version = "6.6.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-sReX6XWocHseM7ZUTKz5A3KHiG7leA7P7UvxiZ1CFe8=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.testrunner";
+    tag = version;
+    hash = "sha256-cvZXQzbIUBq99P0FYSydG1tLNBMFTTvuMvqWGaNFhJc=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools<74" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     zope-interface
     zope-exceptions
-    zope-testing
-    six
   ];
 
+  pythonImportsCheck = [ "zope.testrunner" ];
+
   doCheck = false; # custom test modifies sys.path
 
-  meta = with lib; {
+  pythonNamespaces = [ "zope" ];
+
+  meta = {
     description = "Flexible test runner with layer support";
     mainProgram = "zope-testrunner";
-    homepage = "https://pypi.python.org/pypi/zope.testrunner";
-    license = licenses.zpl20;
+    homepage = "https://github.com/zopefoundation/zope.testrunner";
+    changelog = "https://github.com/zopefoundation/zope.testrunner/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
