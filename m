From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymfy: refactor
Date: Sun, 08 Sep 2024 12:08:11 +0000
Message-ID: <340505.patch.4bc703a63a66@nixpkgs.nixlore.dev>
In-Reply-To: <340505@nixpkgs.nixlore.dev>
References: <340505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340505/commits/4bc703a63a665c9daaa609f5f3c8a8cb12c37375
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymfy/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pymfy/default.nix b/pkgs/development/python-modules/pymfy/default.nix
index 3e71ac6fbb84..5f4a95431f0c 100644
--- a/pkgs/development/python-modules/pymfy/default.nix
+++ b/pkgs/development/python-modules/pymfy/default.nix
@@ -13,20 +13,22 @@
 buildPythonPackage rec {
   pname = "pymfy";
   version = "0.11.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "tetienne";
     repo = "somfy-open-api";
-    rev = "v${version}";
-    sha256 = "0wpjwjmywfyqgwvfa5kwcjpaljc32qa088kk88nl9nqdvc31mzhv";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-G/4aBtsN20QtQnMiBBQWg0mqrmR8FuU2f9g77qvk8nI=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  pythonRelaxDeps = [ "requests-oauthlib" ];
 
-  propagatedBuildInputs = [
+  build-system = [ poetry-core ];
+
+  dependencies = [
     requests
     requests-oauthlib
   ];
@@ -41,7 +43,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python client for the Somfy Open API";
     homepage = "https://github.com/tetienne/somfy-open-api";
-    license = with licenses; [ gpl3Only ];
+    changelog = "https://github.com/tetienne/somfy-open-api/releases/tag/v${version}";
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
   };
 }
