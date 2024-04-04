From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.pynetdicom: refactor
Date: Thu, 04 Apr 2024 13:57:52 +0000
Message-ID: <301555.patch.c9520a8fe379@nixpkgs.nixlore.dev>
In-Reply-To: <301555@nixpkgs.nixlore.dev>
References: <301555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301555/commits/c9520a8fe3797342a524ce3613dc2ede002f299b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynetdicom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pynetdicom/default.nix b/pkgs/development/python-modules/pynetdicom/default.nix
index ff5a13a011d8..82d2951926f9 100644
--- a/pkgs/development/python-modules/pynetdicom/default.nix
+++ b/pkgs/development/python-modules/pynetdicom/default.nix
@@ -6,9 +6,9 @@
 , pydicom
 , pyfakefs
 , pytestCheckHook
-, sqlalchemy
 , pythonOlder
 , setuptools
+, sqlalchemy
 }:
 
 buildPythonPackage rec {
@@ -33,11 +33,11 @@ buildPythonPackage rec {
      })
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pydicom
   ];
 
