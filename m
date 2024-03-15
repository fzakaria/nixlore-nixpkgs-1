From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python311Packages.paypalrestsdk: refactor
Date: Fri, 15 Mar 2024 15:48:37 +0000
Message-ID: <296180.patch.caa1206b99a4@nixpkgs.nixlore.dev>
In-Reply-To: <296180@nixpkgs.nixlore.dev>
References: <296180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296180/commits/caa1206b99a44669b566e6fd422ef432e189dcde
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use PEP517 builder and lingo
- Add imports check
---
 .../python-modules/paypalrestsdk/default.nix  | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/paypalrestsdk/default.nix b/pkgs/development/python-modules/paypalrestsdk/default.nix
index 0562be6ee739..43061b4eeab2 100644
--- a/pkgs/development/python-modules/paypalrestsdk/default.nix
+++ b/pkgs/development/python-modules/paypalrestsdk/default.nix
@@ -1,16 +1,40 @@
-{ buildPythonPackage, fetchPypi
-, requests, six, pyopenssl }:
+{ buildPythonPackage
+, fetchPypi
+
+# build-system
+, setuptools
+
+# dependencies
+, pyopenssl
+, requests
+, six
+}:
 
 buildPythonPackage rec {
   pname = "paypalrestsdk";
   version = "1.13.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-kZUfNtsw1oW5ceFASYSRo1bPHfjv9xZWYDrKTtcs81o=";
   };
 
-  propagatedBuildInputs = [ requests six pyopenssl ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyopenssl
+    requests
+    six
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "paypalrestsdk"
+  ];
 
   meta = {
     homepage = "https://developer.paypal.com/";
