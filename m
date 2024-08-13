From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pdoc3: run tests
Date: Tue, 13 Aug 2024 11:29:55 +0000
Message-ID: <334364.patch.8105df6639c4@nixpkgs.nixlore.dev>
In-Reply-To: <334364@nixpkgs.nixlore.dev>
References: <334364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334364/commits/8105df6639c414b1c72d224b3fc9332cfb62628f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdoc3/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pdoc3/default.nix b/pkgs/development/python-modules/pdoc3/default.nix
index c568605b16f1..cbdbf7464236 100644
--- a/pkgs/development/python-modules/pdoc3/default.nix
+++ b/pkgs/development/python-modules/pdoc3/default.nix
@@ -7,6 +7,7 @@
   markdown,
   setuptools-git,
   setuptools-scm,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,10 @@ buildPythonPackage rec {
     markdown
   ];
 
+  pythonImportsCheck = [ "pdoc" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
   meta = {
     changelog = "https://github.com/pdoc3/pdoc/blob/${src.rev}/CHANGELOG";
     description = "Auto-generate API documentation for Python projects";
