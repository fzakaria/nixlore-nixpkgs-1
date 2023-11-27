From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.aeppl: ignore warnings
Date: Mon, 27 Nov 2023 09:38:15 +0000
Message-ID: <270382.patch.b2221667e217@nixpkgs.nixlore.dev>
In-Reply-To: <270382@nixpkgs.nixlore.dev>
References: <270382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270382/commits/b2221667e21772e1261d870ba63077d1e4b8d750
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aeppl/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aeppl/default.nix b/pkgs/development/python-modules/aeppl/default.nix
index 1633be12bb97..391aae40257e 100644
--- a/pkgs/development/python-modules/aeppl/default.nix
+++ b/pkgs/development/python-modules/aeppl/default.nix
@@ -7,6 +7,7 @@
 , pytestCheckHook
 , pythonOlder
 , scipy
+, typing-extensions
 }:
 
 buildPythonPackage rec {
@@ -14,11 +15,11 @@ buildPythonPackage rec {
   version = "0.1.5";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "aesara-devs";
-    repo = pname;
+    repo = "aeppl";
     rev = "refs/tags/v${version}";
     hash = "sha256-mqBbXwWJwQA2wSHuEdBeXQMfTIcgwYEjpq8AVmOjmHM=";
   };
@@ -27,6 +28,7 @@ buildPythonPackage rec {
     aesara
     numpy
     scipy
+    typing-extensions
   ];
 
   nativeCheckInputs = [
@@ -42,6 +44,13 @@ buildPythonPackage rec {
     "aeppl"
   ];
 
+  pytestFlagsArray = [
+    "-W"
+    "ignore::DeprecationWarning"
+    "-W"
+    "ignore::UserWarning"
+  ];
+
   disabledTests = [
     # Compute issue
     "test_initial_values"
