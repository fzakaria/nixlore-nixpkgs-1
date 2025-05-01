From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiohttp-swagger: modernize
Date: Thu, 01 May 2025 20:22:25 +0000
Message-ID: <403428.patch.914592a83e2b@nixpkgs.nixlore.dev>
In-Reply-To: <403428@nixpkgs.nixlore.dev>
References: <403428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403428/commits/914592a83e2bdf11333301e191c64edcc9582207
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiohttp-swagger/default.nix               | 33 ++++++++++---------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
index 0b7dc5c6ea2e..d25729fa2fae 100644
--- a/pkgs/development/python-modules/aiohttp-swagger/default.nix
+++ b/pkgs/development/python-modules/aiohttp-swagger/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   aiohttp,
   jinja2,
   markupsafe,
@@ -14,18 +15,22 @@
 buildPythonPackage rec {
   pname = "aiohttp-swagger";
   version = "1.0.15";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "cr0hn";
-    repo = pname;
-    rev = version;
+    repo = "aiohttp-swagger";
+    tag = version;
     hash = "sha256-M43sNpbXWXFRTd549cZhvhO35nBB6OH+ki36BzSk87Q=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     aiohttp
     jinja2
     markupsafe
@@ -37,22 +42,20 @@ buildPythonPackage rec {
     pytest-aiohttp
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "markupsafe~=1.1.1" "markupsafe>=1.1.1" \
-      --replace "jinja2~=2.11.2" "jinja2>=2.11.2"
-  '';
+  pythonRelaxDeps = [
+    "markupsafe"
+    "jinja2"
+  ];
 
-  preCheck = ''
-    # The custom client is obsolete
-    rm tests/conftest.py
-  '';
+  disabledTestPaths = [
+    "tests/conftest.py"
+  ];
 
   pythonImportsCheck = [ "aiohttp_swagger" ];
 
-  meta = with lib; {
+  meta = {
     description = "Swagger API Documentation builder for aiohttp";
     homepage = "https://github.com/cr0hn/aiohttp-swagger";
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
