From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.drivelib: refactor
Date: Fri, 06 Sep 2024 12:09:57 +0000
Message-ID: <340065.patch.4ba7c4d3ea7a@nixpkgs.nixlore.dev>
In-Reply-To: <340065@nixpkgs.nixlore.dev>
References: <340065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340065/commits/4ba7c4d3ea7ab024abe492315335d6835a56c952
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drivelib/default.nix       | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/drivelib/default.nix b/pkgs/development/python-modules/drivelib/default.nix
index ff378520cdde..0135ca72954c 100644
--- a/pkgs/development/python-modules/drivelib/default.nix
+++ b/pkgs/development/python-modules/drivelib/default.nix
@@ -1,38 +1,53 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   expiringdict,
+  fetchPypi,
+  google-api-python-client,
   google-auth-httplib2,
   google-auth-oauthlib,
-  google-api-python-client,
+  pythonOlder,
+  setuptools,
+  versioneer,
 }:
 
 buildPythonPackage rec {
   pname = "drivelib";
   version = "0.3.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1bz3dn6wm9mlm2w8czwjmhvf3ws3iggr57hvd8z8acl1qafr2g4m";
+    hash = "sha256-lTyRncKBMoU+ahuekt+LQ/PhNqySf4a4qLSmyo1t468=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # Remove vendorized versioneer.py
+    rm versioneer.py
+  '';
+
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [
+    expiringdict
     google-api-python-client
-    google-auth-oauthlib
     google-auth-httplib2
-    expiringdict
+    google-auth-oauthlib
   ];
 
-  # tests depend on a google auth token
+  # Tests depend on a google auth token
   doCheck = false;
 
   pythonImportsCheck = [ "drivelib" ];
 
   meta = with lib; {
     description = "Easy access to the most common Google Drive API calls";
-    homepage = "https://pypi.org/project/drivelib/";
+    homepage = "https://github.com/Lykos153/python-drivelib";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ gravndal ];
   };
