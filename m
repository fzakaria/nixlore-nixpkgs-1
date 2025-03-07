From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python313Packages.flake8: 7.1.1 -> 7.1.2
Date: Fri, 07 Mar 2025 20:17:48 +0000
Message-ID: <388016.patch.a2818d9068da@nixpkgs.nixlore.dev>
In-Reply-To: <388016@nixpkgs.nixlore.dev>
References: <388016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388016/commits/a2818d9068dad0cf9e59a77fb5457f47322de531
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCQA/flake8/compare/7.1.1...7.1.2

Changelog: https://github.com/PyCQA/flake8/blob/7.1.2/docs/source/release-notes/7.1.2.rst
---
 .../python-modules/flake8/default.nix          | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index 6f2a8c49d570..ca60957189b1 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   isPyPy,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   mccabe,
@@ -13,17 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8";
-  version = "7.1.1";
-
-  disabled = pythonOlder "3.8";
-
+  version = "7.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8";
-    rev = version;
-    hash = "sha256-6iCZEapftHqd9okJS1wMzIjjmWahrmmZtXd7SUMVcmE=";
+    tag = version;
+    hash = "sha256-VhHWGO8UIf77IzVxz9SCpg6Z/ebRmIJQLlSGsKY9Y0E=";
   };
 
   build-system = [ setuptools ];
@@ -42,12 +38,12 @@ buildPythonPackage rec {
     "test_tokenization_error_but_not_syntax_error"
   ];
 
-  meta = with lib; {
-    changelog = "https://github.com/PyCQA/flake8/blob/${src.rev}/docs/source/release-notes/${version}.rst";
+  meta = {
+    changelog = "https://github.com/PyCQA/flake8/blob/${src.tag}/docs/source/release-notes/${version}.rst";
     description = "Modular source code checker: pep8, pyflakes and co";
     homepage = "https://github.com/PyCQA/flake8";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "flake8";
   };
 }
