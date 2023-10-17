From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.klein: refactor
Date: Tue, 17 Oct 2023 05:03:27 +0000
Message-ID: <261562.patch.fec354b432e0@nixpkgs.nixlore.dev>
In-Reply-To: <261562@nixpkgs.nixlore.dev>
References: <261562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261562/commits/fec354b432e05761ff0b1de685cfd236d5ef241b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove an unused input
- use a new parameter, pyproject
- add runHooks to checkPhase
---
 pkgs/development/python-modules/klein/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/klein/default.nix b/pkgs/development/python-modules/klein/default.nix
index 1abf1ea53161..f6f00109c733 100644
--- a/pkgs/development/python-modules/klein/default.nix
+++ b/pkgs/development/python-modules/klein/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , attrs
 , buildPythonPackage
 , fetchFromGitHub
@@ -8,18 +7,20 @@
 , incremental
 , python
 , pythonOlder
+, setuptools
 , treq
 , tubes
 , twisted
 , typing-extensions
 , werkzeug
+, wheel
 , zope_interface
 }:
 
 buildPythonPackage rec {
   pname = "klein";
   version = "23.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -30,6 +31,11 @@ buildPythonPackage rec {
     hash = "sha256-2oU1HGBkBXjrpMvsiHgbAJ4M/5650ZjJkwo/Yk4nz3I=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
   propagatedBuildInputs = [
     attrs
     hyperlink
@@ -48,7 +54,11 @@ buildPythonPackage rec {
   ];
 
   checkPhase = ''
+    runHook preCheck
+
     ${python.interpreter} -m twisted.trial klein
+
+    runHook postCheck
   '';
 
   pythonImportsCheck = [
