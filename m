From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.jaraco-net: 10.2.0 -> 10.2.3
Date: Tue, 25 Feb 2025 22:36:04 +0000
Message-ID: <385111.patch.ee0e5d7a19dc@nixpkgs.nixlore.dev>
In-Reply-To: <385111@nixpkgs.nixlore.dev>
References: <385111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385111/commits/ee0e5d7a19dcb42e10f85b8f5ac3fedd93b19c5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.net/compare/refs/tags/v10.2.0...v10.2.3

Changelog: https://github.com/jaraco/jaraco.net/blob/v10.2.3/NEWS.rst
---
 .../python-modules/jaraco-net/default.nix     | 29 +++++++------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-net/default.nix b/pkgs/development/python-modules/jaraco-net/default.nix
index 2d02e245b4ac..fe6497b618b9 100644
--- a/pkgs/development/python-modules/jaraco-net/default.nix
+++ b/pkgs/development/python-modules/jaraco-net/default.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   setuptools-scm,
+  autocommand,
   more-itertools,
   beautifulsoup4,
   mechanize,
@@ -27,31 +27,29 @@
   cherrypy,
   importlib-resources,
   pyparsing,
-  requests-mock,
+  pytest-responses,
   nettools,
 }:
 
 buildPythonPackage rec {
   pname = "jaraco-net";
-  version = "10.2.0";
-
-  disabled = pythonOlder "3.7";
-
-  format = "pyproject";
+  version = "10.2.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaraco";
     repo = "jaraco.net";
     tag = "v${version}";
-    hash = "sha256-z9+gz6Sos0uluU5icXJN9OMmWFErVrJXBvoBcKv6Wwg=";
+    hash = "sha256-yZbiCGUZqJQdV3/vtNLs+B9ZDin2PH0agR4kYvB5HxA=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    autocommand
     more-itertools
     beautifulsoup4
     mechanize
@@ -77,23 +75,18 @@ buildPythonPackage rec {
     cherrypy
     importlib-resources
     pyparsing
-    requests-mock
+    pytest-responses
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ nettools ];
 
   disabledTestPaths = [
-    # doesn't actually contain tests
-    "fabfile.py"
     # require networking
+    "jaraco/net/icmp.py"
     "jaraco/net/ntp.py"
     "jaraco/net/scanner.py"
-    "tests/test_cookies.py"
   ];
 
-  # cherrypy does not support Python 3.11
-  doCheck = pythonOlder "3.11";
-
   meta = {
-    changelog = "https://github.com/jaraco/jaraco.net/blob/${src.rev}/CHANGES.rst";
+    changelog = "https://github.com/jaraco/jaraco.net/blob/${src.tag}/NEWS.rst";
     description = "Networking tools by jaraco";
     homepage = "https://github.com/jaraco/jaraco.net";
     license = lib.licenses.mit;
