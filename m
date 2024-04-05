From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.b2sdk: refactor
Date: Fri, 05 Apr 2024 18:02:38 +0000
Message-ID: <301896.patch.2c95edc35bd0@nixpkgs.nixlore.dev>
In-Reply-To: <301896@nixpkgs.nixlore.dev>
References: <301896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301896/commits/2c95edc35bd0c5e1848c119cdf2526c0ff482ab5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/b2sdk/default.nix          | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
index acf03d7fb1a8..d67e60ef517e 100644
--- a/pkgs/development/python-modules/b2sdk/default.nix
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -4,15 +4,15 @@
 , fetchFromGitHub
 , glibcLocales
 , importlib-metadata
-, packaging
 , logfury
+, packaging
+, pdm-backend
 , pyfakefs
-, pytestCheckHook
 , pytest-lazy-fixture
 , pytest-mock
+, pytestCheckHook
 , pythonOlder
 , pythonRelaxDepsHook
-, pdm-backend
 , requests
 , tqdm
 , typing-extensions
@@ -32,8 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-0/UC4O19oO8SpboiPIhvkWBA8XHpc279fl377MooK54=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     pdm-backend
+  ];
+
+  nativeBuildInputs = [
     pythonRelaxDepsHook
   ];
 
@@ -41,11 +44,10 @@ buildPythonPackage rec {
     "setuptools"
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     packaging
     logfury
     requests
-    tqdm
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ] ++ lib.optionals (pythonOlder "3.12") [
@@ -53,10 +55,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pyfakefs
     pytest-lazy-fixture
     pytest-mock
-    pyfakefs
+    pytestCheckHook
+    tqdm
   ] ++ lib.optionals stdenv.isLinux [
     glibcLocales
   ];
