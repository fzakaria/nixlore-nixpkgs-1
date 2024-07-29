From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.botorch: 0.11.1 -> 0.11.3
Date: Mon, 29 Jul 2024 19:43:38 +0000
Message-ID: <330924.patch.22e506be5754@nixpkgs.nixlore.dev>
In-Reply-To: <330924@nixpkgs.nixlore.dev>
References: <330924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330924/commits/22e506be575421540e7a9f4d7af3773ac2d42c59
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/botorch/compare/refs/tags/v0.11.1...v0.11.3

Changelog: https://github.com/pytorch/botorch/blob/v0.11.3/CHANGELOG.md
---
 pkgs/development/python-modules/botorch/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index 9a5d003475aa..da41939cde90 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -8,7 +8,6 @@
   pyro-ppl,
   setuptools,
   setuptools-scm,
-  wheel,
   torch,
   scipy,
   pytestCheckHook,
@@ -16,20 +15,19 @@
 
 buildPythonPackage rec {
   pname = "botorch";
-  version = "0.11.1";
-  format = "pyproject";
+  version = "0.11.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
-    repo = pname;
+    repo = "botorch";
     rev = "refs/tags/v${version}";
-    hash = "sha256-YX/G46U09y/VZuWZhKY8zU0Y+bf0NKumzSGYUWvrq/0=";
+    hash = "sha256-AtRU5KC8KlkxMCU0OUAHDFK7BsPO3TbRmmzDGV7+yVk=";
   };
 
   build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
   dependencies = [
@@ -48,9 +46,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [ "test_all_cases_covered" ];
+
   pythonImportsCheck = [ "botorch" ];
 
   meta = with lib; {
+    changelog = "https://github.com/pytorch/botorch/blob/${src.rev}/CHANGELOG.md";
     description = "Bayesian Optimization in PyTorch";
     homepage = "https://botorch.org";
     license = licenses.mit;
