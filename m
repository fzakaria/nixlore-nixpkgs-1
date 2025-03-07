From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pandoc-latex-environment: fix build
Date: Fri, 07 Mar 2025 18:20:41 +0000
Message-ID: <387976.patch.b7e39b9885cd@nixpkgs.nixlore.dev>
In-Reply-To: <387976@nixpkgs.nixlore.dev>
References: <387976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387976/commits/b7e39b9885cd1c8d5594290e4233d775fc34f2c7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandoc-latex-environment/default.nix  | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pandoc-latex-environment/default.nix b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
index ec5066c1a2d8..6ccf7dd09ce6 100644
--- a/pkgs/development/python-modules/pandoc-latex-environment/default.nix
+++ b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
@@ -2,11 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  poetry-dynamic-versioning,
   panflute,
   pytestCheckHook,
   pandoc,
+  hatchling,
+  hatch-vcs,
 }:
 
 buildPythonPackage rec {
@@ -22,9 +22,10 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatchling
+    hatch-vcs
   ];
+
   dependencies = [ panflute ];
 
   pythonImportsCheck = [ "pandoc_latex_environment" ];
