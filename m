From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.citeproc-py: Remove nose dependency and re-enable tests
Date: Fri, 26 Jul 2024 18:21:47 +0000
Message-ID: <330237.patch.65ca851437b4@nixpkgs.nixlore.dev>
In-Reply-To: <330237@nixpkgs.nixlore.dev>
References: <330237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330237/commits/65ca851437b4ff1e37a3601465a3b535d6936e90
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/citeproc-py/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
index 3cdb2e6bafe2..cca965d34f94 100644
--- a/pkgs/development/python-modules/citeproc-py/default.nix
+++ b/pkgs/development/python-modules/citeproc-py/default.nix
@@ -2,10 +2,10 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  nose,
   git,
   lxml,
   rnc2rng,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -23,11 +23,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ lxml ];
 
   nativeCheckInputs = [
-    nose
     git
+    pytestCheckHook
   ];
-  checkPhase = "nosetests tests";
-  doCheck = false; # seems to want a Git repository, but fetchgit with leaveDotGit also fails
+
   pythonImportsCheck = [ "citeproc" ];
 
   meta = with lib; {
