From: "Daniel Laing" <daniel@daniellaing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymysql: 1.2.0 -> 1.2.4
Date: Fri, 11 Dec 2026 15:51:45 +0000
Message-ID: <600860.patch.3101d5eec646@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/3101d5eec646129f4ed96fb1329d1aa814fe0b11
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymysql/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pymysql/default.nix b/pkgs/development/python-modules/pymysql/default.nix
index b93585d91c4b..e8292226967e 100644
--- a/pkgs/development/python-modules/pymysql/default.nix
+++ b/pkgs/development/python-modules/pymysql/default.nix
@@ -1,20 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   cryptography,
 }:
-
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymysql";
-  version = "1.2.0";
+  version = "1.2.4";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "pymysql";
-    inherit version;
-    hash = "sha256-bHsXymhpiBBNdCbCeJW0Vc3uo+nTzrEnDww3BP6tjDM=";
+  src = fetchFromGitHub {
+    owner = "PyMySQL";
+    repo = "PyMySQL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cvM8ykSu0z5QyA8YgrxSB9+HBjH9qsVV5TE36fYfjXg=";
   };
 
   build-system = [ setuptools ];
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.kalbasit ];
   };
-}
+})
