From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.stevedore: 5.1.0 -> 5.2.0
Date: Sat, 24 Feb 2024 16:14:50 +0000
Message-ID: <291186.patch.bbba4ceb46fb@nixpkgs.nixlore.dev>
In-Reply-To: <291186@nixpkgs.nixlore.dev>
References: <291186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291186/commits/bbba4ceb46fb13c8abcc5583a22fe0051e43e5f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stevedore/default.nix      | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/stevedore/default.nix b/pkgs/development/python-modules/stevedore/default.nix
index b2328f8d9ff4..c97a6a93c972 100644
--- a/pkgs/development/python-modules/stevedore/default.nix
+++ b/pkgs/development/python-modules/stevedore/default.nix
@@ -2,33 +2,32 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, importlib-metadata
 , pbr
 , setuptools
-, six
 }:
 
 buildPythonPackage rec {
   pname = "stevedore";
-  version = "5.1.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
+  version = "5.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-pUU0rPm4m8ftJkgHATtQW/B/dNvkvPo30yvQY4cLCHw=";
+    hash = "sha256-Rrk8pA4RFM6pPXOKbB42U5aYG7a7eMJwRbdYfJRzVE0=";
   };
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [
     pbr
     setuptools
-    six
-  ] ++ lib.optionals (pythonOlder "3.8") [
-    importlib-metadata
   ];
 
   doCheck = false;
-  pythonImportsCheck = [ "stevedore" ];
+
+  pythonImportsCheck = [
+    "stevedore"
+  ];
 
   meta = with lib; {
     description = "Manage dynamic plugins for Python applications";
