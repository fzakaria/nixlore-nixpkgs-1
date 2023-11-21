From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.asf-search: add tenacity
Date: Tue, 21 Nov 2023 18:46:42 +0000
Message-ID: <269021.patch.7079731dd30a@nixpkgs.nixlore.dev>
In-Reply-To: <269021@nixpkgs.nixlore.dev>
References: <269021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269021/commits/7079731dd30aaa2272430ff85d9d2d4710d7a1db
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e459cf2c3272fd5e48396d3516c8f9762ff83518)
---
 .../python-modules/asf-search/default.nix     | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
index a5177a6b7e18..69c452ecb153 100644
--- a/pkgs/development/python-modules/asf-search/default.nix
+++ b/pkgs/development/python-modules/asf-search/default.nix
@@ -1,18 +1,19 @@
 { lib
 , buildPythonPackage
+, dateparser
+, defusedxml
 , fetchFromGitHub
-, pythonOlder
-, requests
-, shapely
-, python-dateutil
-, pytz
 , importlib-metadata
 , numpy
-, dateparser
-, remotezip
 , pytestCheckHook
+, python-dateutil
+, pythonOlder
+, pytz
+, remotezip
+, requests
 , requests-mock
-, defusedxml
+, shapely
+, tenacity
 }:
 
 buildPythonPackage rec {
@@ -30,23 +31,21 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    requests
-    shapely
-    python-dateutil
-    pytz
+    dateparser
     importlib-metadata
     numpy
-    dateparser
+    python-dateutil
+    pytz
     remotezip
+    requests
+    shapely
   ];
 
   nativeCheckInputs = [
+    defusedxml
     pytestCheckHook
-  ];
-
-  checkInputs = [
     requests-mock
-    defusedxml
+    tenacity
   ];
 
   pythonImportsCheck = [
