From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.jwt: refactor
Date: Mon, 23 Jun 2025 13:50:53 +0000
Message-ID: <419270.patch.aa4026ae93ea@nixpkgs.nixlore.dev>
In-Reply-To: <419270@nixpkgs.nixlore.dev>
References: <419270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419270/commits/aa4026ae93eaaa0212316afdbf7a2a0e7a2d5629
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jwt/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jwt/default.nix b/pkgs/development/python-modules/jwt/default.nix
index 8f2b623ccca6..c420372cee61 100644
--- a/pkgs/development/python-modules/jwt/default.nix
+++ b/pkgs/development/python-modules/jwt/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  setuptools,
   cryptography,
   freezegun,
   pytestCheckHook,
@@ -12,11 +13,11 @@
 buildPythonPackage rec {
   pname = "jwt";
   version = "1.4.0";
-  format = "setuptools";
+  pyproject = true;
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
-    inherit version;
     owner = "GehirnInc";
     repo = "python-jwt";
     tag = "v${version}";
@@ -28,7 +29,9 @@ buildPythonPackage rec {
     substituteInPlace setup.cfg --replace "--flake8" ""
   '';
 
-  propagatedBuildInputs = [ cryptography ];
+  build-system = [ setuptools ];
+
+  dependencies = [ cryptography ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -38,10 +41,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jwt" ];
 
-  meta = with lib; {
+  meta = {
     description = "JSON Web Token library for Python 3";
     homepage = "https://github.com/GehirnInc/python-jwt";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ thornycrackers ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ thornycrackers ];
   };
 }
