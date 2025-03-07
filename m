From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python313Packages.pyopenssl: 24.3.0 -> 25.0.0
Date: Fri, 07 Mar 2025 09:58:13 +0000
Message-ID: <387840.patch.45e74e52d708@nixpkgs.nixlore.dev>
In-Reply-To: <387840@nixpkgs.nixlore.dev>
References: <387840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387840/commits/45e74e52d70819f060675ca965b31617ce374f9f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyca/pyopenssl/blob/25.0.0/CHANGELOG.rst
---
 pkgs/development/python-modules/pyopenssl/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index 44a525bcb695..6ae9fcb8e966 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -6,6 +6,7 @@
   openssl,
   setuptools,
   cryptography,
+  typing-extensions,
   pytestCheckHook,
   pretend,
   sphinxHook,
@@ -15,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pyopenssl";
-  version = "24.3.0";
+  version = "25.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "pyopenssl";
     tag = version;
-    hash = "sha256-otK7Y7Kb/l3QOErhAcuDHB/CKG9l1vH2BTnOieAWNc0=";
+    hash = "sha256-CQHLEtNb2jX7WNAYlmv5EIgepetMl81Xl3AJuRqOHow=";
   };
 
   outputs = [
@@ -41,7 +42,10 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "cryptography" ];
 
-  dependencies = [ cryptography ];
+  dependencies = [
+    cryptography
+    typing-extensions
+  ];
 
   nativeCheckInputs = [
     pretend
