From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.clikit: refactor
Date: Fri, 18 Oct 2024 19:07:54 +0000
Message-ID: <349601.patch.be871f95e97c@nixpkgs.nixlore.dev>
In-Reply-To: <349601@nixpkgs.nixlore.dev>
References: <349601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349601/commits/be871f95e97c25964329541ddcc8a6519dddc95c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clikit/default.nix         | 49 ++++++-------------
 1 file changed, 16 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/clikit/default.nix b/pkgs/development/python-modules/clikit/default.nix
index 0ecca4ea0fa8..7231d0e44e76 100644
--- a/pkgs/development/python-modules/clikit/default.nix
+++ b/pkgs/development/python-modules/clikit/default.nix
@@ -1,57 +1,39 @@
 {
   lib,
   buildPythonPackage,
+  crashtest,
   fetchFromGitHub,
-  isPy27,
-  pythonAtLeast,
+  pastel,
   poetry-core,
-
-  # propagates
   pylev,
-  pastel,
-
-  # python36+
-  crashtest,
-
-  # python2
-  typing,
-  enum34,
-
-  # tests
   pytest-mock,
   pytestCheckHook,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "clikit";
   version = "0.6.2";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "sdispater";
-    repo = pname;
+    repo = "clikit";
     rev = "refs/tags/${version}";
     hash = "sha256-xAsUNhVQBjtSFHyjjnicAKRC3+Tdn3AdGDUYhmOOIdA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace \
-      'crashtest = { version = "^0.3.0", python = "^3.6" }' \
-      'crashtest = { version = "*", python = "^3.6" }'
-  '';
+  pythonRelaxDeps = [ "crashtest" ];
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs =
-    [
-      pylev
-      pastel
-    ]
-    ++ lib.optionals (pythonAtLeast "3.6") [ crashtest ]
-    ++ lib.optionals isPy27 [
-      typing
-      enum34
-    ];
+  dependencies = [
+    crashtest
+    pastel
+    pylev
+  ];
 
   nativeCheckInputs = [
     pytest-mock
@@ -61,8 +43,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "clikit" ];
 
   meta = with lib; {
-    homepage = "https://github.com/sdispater/clikit";
     description = "Group of utilities to build beautiful and testable command line interfaces";
+    homepage = "https://github.com/sdispater/clikit";
+    changelog = "https://github.com/sdispater/clikit/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ jakewaksbaum ];
   };
