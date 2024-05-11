From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.bloodyad: 1.1.1 -> 2.0.3
Date: Sat, 11 May 2024 18:39:56 +0000
Message-ID: <310899.patch.34bd09b643cd@nixpkgs.nixlore.dev>
In-Reply-To: <310899@nixpkgs.nixlore.dev>
References: <310899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310899/commits/34bd09b643cdd146ddd37eec4e8f90b21121ada2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CravateRouge/bloodyAD/compare/refs/tags/v1.1.1...v2.0.3

Changelog: https://github.com/CravateRouge/bloodyAD/releases/tag/v2.0.3
---
 .../python-modules/bloodyad/default.nix            | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bloodyad/default.nix b/pkgs/development/python-modules/bloodyad/default.nix
index 11d26f32fbae..f2bbe1cbf6c5 100644
--- a/pkgs/development/python-modules/bloodyad/default.nix
+++ b/pkgs/development/python-modules/bloodyad/default.nix
@@ -1,10 +1,13 @@
 { lib
+, asn1crypto
 , buildPythonPackage
 , cryptography
+, dnspython
 , fetchFromGitHub
 , gssapi
 , hatchling
 , ldap3
+, msldap
 , pyasn1
 , pytestCheckHook
 , pythonOlder
@@ -13,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "bloodyad";
-  version = "1.1.1";
+  version = "2.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,17 +25,20 @@ buildPythonPackage rec {
     owner = "CravateRouge";
     repo = "bloodyAD";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wnq+HTAPnC7pSGI2iytSyHmdqtUq2pUnNwZnsGX8CL4=";
+    hash = "sha256-+Lw9Apm+zzUlM19fGgxOb2bTmmKQ1Nd7dUjF9rhHXKQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    asn1crypto
     cryptography
+    dnspython
     gssapi
     ldap3
+    msldap
     pyasn1
     winacl
   ];
