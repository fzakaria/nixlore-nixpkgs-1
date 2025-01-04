From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pypy310Packages.flake8: disable failing tests
Date: Sat, 04 Jan 2025 11:45:33 +0000
Message-ID: <370833.patch.510a1ff25535@nixpkgs.nixlore.dev>
In-Reply-To: <370833@nixpkgs.nixlore.dev>
References: <370833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370833/commits/510a1ff255357e605d5acd305f65f814a9a5ec38
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index 624f36a7447a..6f2a8c49d570 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  isPyPy,
   pythonOlder,
   fetchFromGitHub,
   setuptools,
@@ -35,6 +36,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals isPyPy [
+    # tests fail due to slightly different error position
+    "test_tokenization_error_is_a_syntax_error"
+    "test_tokenization_error_but_not_syntax_error"
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/PyCQA/flake8/blob/${src.rev}/docs/source/release-notes/${version}.rst";
     description = "Modular source code checker: pep8, pyflakes and co";
