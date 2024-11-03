From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyfxa: fix build, add missing dependencies
Date: Sun, 03 Nov 2024 09:23:13 +0000
Message-ID: <353315.patch.7d3e3f0d6161@nixpkgs.nixlore.dev>
In-Reply-To: <353315@nixpkgs.nixlore.dev>
References: <353315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353315/commits/7d3e3f0d6161c6bac8471bb9eefa6ae46b0dadc3
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfxa/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyfxa/default.nix b/pkgs/development/python-modules/pyfxa/default.nix
index 4460239e6368..d3a4dcfac3ed 100644
--- a/pkgs/development/python-modules/pyfxa/default.nix
+++ b/pkgs/development/python-modules/pyfxa/default.nix
@@ -12,8 +12,8 @@
   pythonOlder,
   requests,
   responses,
-  setuptools,
-  six,
+  hatchling,
+  parameterized,
 }:
 
 buildPythonPackage rec {
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     hash = "sha256-dTsWFWaqX6YypNJz9WSlcxJlYOstmTu2ZgOG3RPSViw=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     cryptography
@@ -36,8 +36,6 @@ buildPythonPackage rec {
     pybrowserid
     pyjwt
     requests
-    setuptools # imports pkg_resources
-    six
   ];
 
   nativeCheckInputs = [
@@ -45,6 +43,7 @@ buildPythonPackage rec {
     mock
     responses
     pytestCheckHook
+    parameterized
   ];
 
   pythonImportsCheck = [ "fxa" ];
