From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python313Packages.minikerberos: refactor
Date: Sat, 31 May 2025 21:19:10 +0000
Message-ID: <412764.patch.a9343e77582b@nixpkgs.nixlore.dev>
In-Reply-To: <412764@nixpkgs.nixlore.dev>
References: <412764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412764/commits/a9343e77582b6e0937c9329510ebd6aa5fb5ac58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/minikerberos/default.nix          | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/minikerberos/default.nix b/pkgs/development/python-modules/minikerberos/default.nix
index 03b560720c13..da19cfe55652 100644
--- a/pkgs/development/python-modules/minikerberos/default.nix
+++ b/pkgs/development/python-modules/minikerberos/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   fetchPypi,
   oscrypto,
-  pythonOlder,
+  setuptools,
   six,
   tqdm,
   unicrypto,
@@ -14,16 +14,16 @@
 buildPythonPackage rec {
   pname = "minikerberos";
   version = "0.4.6";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Vv04ngYZcEO32J7ucT6aXyu1RgINtqBk4ZIddA+VcpA=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     asn1crypto
     asysocks
     oscrypto
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     description = "Kerberos manipulation library in Python";
     homepage = "https://github.com/skelsec/minikerberos";
     changelog = "https://github.com/skelsec/minikerberos/releases/tag/${version}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
