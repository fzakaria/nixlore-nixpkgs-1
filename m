From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyisy: 3.1.14 -> 3.4.0
Date: Mon, 31 Mar 2025 02:42:23 +0000
Message-ID: <394772.patch.c5efe798bc66@nixpkgs.nixlore.dev>
In-Reply-To: <394772@nixpkgs.nixlore.dev>
References: <394772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394772/commits/c5efe798bc669169236f248e095ee2f91cafa1ed
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/automicus/PyISY/compare/refs/tags/v3.1.14...v3.4.0

Changelog: https://github.com/automicus/PyISY/releases/tag/v3.1.15
           https://github.com/automicus/PyISY/releases/tag/v3.2.0
           https://github.com/automicus/PyISY/releases/tag/v3.3.0
           https://github.com/automicus/PyISY/releases/tag/v3.4.0
---
 pkgs/development/python-modules/pyisy/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyisy/default.nix b/pkgs/development/python-modules/pyisy/default.nix
index 30d2b6faa50f..210704420c69 100644
--- a/pkgs/development/python-modules/pyisy/default.nix
+++ b/pkgs/development/python-modules/pyisy/default.nix
@@ -5,23 +5,20 @@
   colorlog,
   fetchFromGitHub,
   python-dateutil,
-  pythonOlder,
   requests,
   setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "pyisy";
-  version = "3.1.14";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "3.4.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "automicus";
     repo = "PyISY";
     tag = "v${version}";
-    hash = "sha256-OvWdKr8RlXRnAUMHSPhJDacvKeRa8QGPmGPQWLG2ouk=";
+    hash = "sha256-rXSkDG7AK8+r4x3ttk7GJw1hH+xLLVx0gTGK0PvQNfE=";
   };
 
   postPatch = ''
@@ -29,9 +26,9 @@ buildPythonPackage rec {
       --replace 'version_format="{tag}"' 'version="${version}"'
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     colorlog
     python-dateutil
@@ -46,7 +43,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module to talk to ISY994 from UDI";
     homepage = "https://github.com/automicus/PyISY";
-    changelog = "https://github.com/automicus/PyISY/releases/tag/v${version}";
+    changelog = "https://github.com/automicus/PyISY/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ dotlambda ];
   };
