From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] python312Packages.zconfig: refactor
Date: Mon, 30 Dec 2024 09:23:03 +0000
Message-ID: <369331.patch.6d0259c66375@nixpkgs.nixlore.dev>
In-Reply-To: <369331@nixpkgs.nixlore.dev>
References: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331/commits/6d0259c66375b00afd661fa5f7a2013c580fefd7
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zconfig/default.nix        | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/zconfig/default.nix b/pkgs/development/python-modules/zconfig/default.nix
index d31124a9ac1e..86a5a18c0fe8 100644
--- a/pkgs/development/python-modules/zconfig/default.nix
+++ b/pkgs/development/python-modules/zconfig/default.nix
@@ -5,9 +5,7 @@
   docutils,
   fetchPypi,
   manuel,
-  pygments,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   zope-testrunner,
 }:
@@ -17,8 +15,6 @@ buildPythonPackage rec {
   version = "4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-tqed2hV/NpjIdo0s7cJjIW6K8kDTz50JoCpkKREU6yA=";
@@ -26,29 +22,24 @@ buildPythonPackage rec {
 
   patches = lib.optional stdenv.hostPlatform.isMusl ./remove-setlocale-test.patch;
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  buildInputs = [
+  nativeCheckInputs = [
     docutils
     manuel
-  ];
-
-  propagatedBuildInputs = [ zope-testrunner ];
-
-  nativeCheckInputs = [
-    pygments
     pytestCheckHook
+    zope-testrunner
   ];
 
   pythonImportsCheck = [ "ZConfig" ];
 
   pytestFlagsArray = [ "-s" ];
 
-  meta = with lib; {
+  meta = {
     description = "Structured Configuration Library";
     homepage = "https://github.com/zopefoundation/ZConfig";
     changelog = "https://github.com/zopefoundation/ZConfig/blob/${version}/CHANGES.rst";
-    license = licenses.zpl20;
+    license = lib.licenses.zpl21;
     maintainers = [ ];
   };
 }
