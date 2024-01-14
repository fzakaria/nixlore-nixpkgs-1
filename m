From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.inquirerpy: refactor
Date: Sun, 14 Jan 2024 17:07:23 +0000
Message-ID: <280972.patch.6f98d8fdc7cf@nixpkgs.nixlore.dev>
In-Reply-To: <280972@nixpkgs.nixlore.dev>
References: <280972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280972/commits/6f98d8fdc7cf5ba61d7f9bdfb97fe1c3781b4b30
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/inquirerpy/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/inquirerpy/default.nix b/pkgs/development/python-modules/inquirerpy/default.nix
index c5460abaf7b9..37d08f41512f 100644
--- a/pkgs/development/python-modules/inquirerpy/default.nix
+++ b/pkgs/development/python-modules/inquirerpy/default.nix
@@ -1,23 +1,19 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, furo
-, myst-parser
 , pfzy
 , poetry-core
 , prompt-toolkit
 , pytestCheckHook
 , pythonOlder
-, sphinx
-, sphinx-autobuild
-, sphinx-copybutton
 }:
 
 buildPythonPackage rec {
   pname = "inquirerpy";
   version = "0.3.4";
-  format = "pyproject";
+  pyproject = true;
 
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "kazhala";
@@ -51,11 +47,10 @@ buildPythonPackage rec {
     "tests/base/test_list.py"
   ];
 
-
   meta = with lib; {
     description = "Python port of Inquirer.js";
     homepage = "https://github.com/kazhala/InquirerPy";
-    changelog = "https://github.com/kazhala/InquirerPy/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/kazhala/InquirerPy/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
