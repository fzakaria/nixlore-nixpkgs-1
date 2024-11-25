From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.nsapi: refactor
Date: Mon, 25 Nov 2024 16:14:18 +0000
Message-ID: <359034.patch.416be31d221d@nixpkgs.nixlore.dev>
In-Reply-To: <359034@nixpkgs.nixlore.dev>
References: <359034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359034/commits/416be31d221d366ca3ede57a358db066aa73338b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nsapi/default.nix            | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/nsapi/default.nix b/pkgs/development/python-modules/nsapi/default.nix
index b5270665e24e..4184a743751c 100644
--- a/pkgs/development/python-modules/nsapi/default.nix
+++ b/pkgs/development/python-modules/nsapi/default.nix
@@ -2,16 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  future,
   pythonOlder,
   pytz,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "nsapi";
   version = "3.1.2";
-  format = "setuptools";
-  disabled = pythonOlder "3.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "aquatix";
@@ -20,10 +21,9 @@ buildPythonPackage rec {
     sha256 = "sha256-H8qxqzcGZ52W/HbTuKdnfnaYdZFaxzuUhrniS1zsL2w=";
   };
 
-  propagatedBuildInputs = [
-    future
-    pytz
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pytz ];
 
   # Project has no tests
   doCheck = false;
@@ -33,7 +33,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module to query routes of the Dutch railways";
     homepage = "https://github.com/aquatix/ns-api/";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/aquatix/ns-api/releases/tag/v${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
