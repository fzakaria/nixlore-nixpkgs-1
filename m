From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.webauthn: 2.2.0 -> 2.4.0
Date: Thu, 26 Dec 2024 15:08:21 +0000
Message-ID: <368359.patch.e0a58f2bf31b@nixpkgs.nixlore.dev>
In-Reply-To: <368359@nixpkgs.nixlore.dev>
References: <368359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368359/commits/e0a58f2bf31b0e8f48f9cf5933d740602dfb41c5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/duo-labs/py_webauthn/blob/v2.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/webauthn/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/webauthn/default.nix b/pkgs/development/python-modules/webauthn/default.nix
index 476445e0d462..79a57455f714 100644
--- a/pkgs/development/python-modules/webauthn/default.nix
+++ b/pkgs/development/python-modules/webauthn/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "webauthn";
-  version = "2.2.0";
+  version = "2.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,8 +21,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "duo-labs";
     repo = "py_webauthn";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-NBCR5GwmXA6COP9NOYnoD3l1vuOpym/kyNawd8FstLc=";
+    tag = "v${version}";
+    hash = "sha256-5WSNrUm+V7KHoWYy2NCpb/C9x5+vIb7ddEpAcv2UQZo=";
   };
 
   build-system = [ setuptools ];
@@ -38,11 +38,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "webauthn" ];
 
-  disabledTests = [
-    # TypeError: X509StoreContextError.__init__() missing 1 required...
-    #"test_throws_on_bad_root_cert"
-  ];
-
   meta = with lib; {
     description = "Implementation of the WebAuthn API";
     homepage = "https://github.com/duo-labs/py_webauthn";
