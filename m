From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.linkify-it-py: refactor
Date: Wed, 20 Mar 2024 06:00:54 +0000
Message-ID: <297385.patch.47ebba221532@nixpkgs.nixlore.dev>
In-Reply-To: <297385@nixpkgs.nixlore.dev>
References: <297385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297385/commits/47ebba221532cbaa9071c035fd5d2d868a1409cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linkify-it-py/default.nix        | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
index 660e3cd2d9b9..a1bf7547bc6d 100644
--- a/pkgs/development/python-modules/linkify-it-py/default.nix
+++ b/pkgs/development/python-modules/linkify-it-py/default.nix
@@ -10,13 +10,13 @@
 buildPythonPackage rec {
   pname = "linkify-it-py";
   version = "2.0.2";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "tsutsu3";
-    repo = pname;
+    repo = "linkify-it-py";
     rev = "refs/tags/v${version}";
     hash = "sha256-e3k2RblqvzWSSIrJL6ib2dxFw7T5vXlN8DrCV1qEr6w=";
   };
@@ -29,17 +29,18 @@ buildPythonPackage rec {
     uc-micro-py
   ];
 
-  pythonImportsCheck = [
-    "linkify_it"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "linkify_it"
+  ];
+
   meta = with lib; {
     description = "Links recognition library with full unicode support";
     homepage = "https://github.com/tsutsu3/linkify-it-py";
+    changelog = "https://github.com/tsutsu3/linkify-it-py/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ AluisioASG ];
   };
