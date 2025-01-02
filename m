From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mistune: 3.0.2 -> 3.1.0
Date: Thu, 02 Jan 2025 13:47:12 +0000
Message-ID: <370240.patch.c336ae316528@nixpkgs.nixlore.dev>
In-Reply-To: <370240@nixpkgs.nixlore.dev>
References: <370240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370240/commits/c336ae31652829aea181b6180eee1dd691ef4d08
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lepture/mistune/compare/refs/tags/v3.0.2...v3.1.0

Changelog: https://github.com/lepture/mistune/blob/v3.1.0/docs/changes.rst
---
 .../python-modules/mistune/default.nix        | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index 4cca52b9daac..129cef19d5ad 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -9,30 +9,29 @@
 
 buildPythonPackage rec {
   pname = "mistune";
-  version = "3.0.2";
+  version = "3.1.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  format = "pyproject";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "lepture";
     repo = "mistune";
     tag = "v${version}";
-    hash = "sha256-OoTiqJ7hsFP1Yx+7xW3rL+Yc/O2lCMdhBBbaZucyZXM=";
+    hash = "sha256-gXCFBe58Ij6CiwTddsI4tkPsGBR2z9D8dnxlvTXGSMw=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "mistune" ];
 
-  meta = with lib; {
-    changelog = "https://github.com/lepture/mistune/blob/${src.rev}/docs/changes.rst";
+  meta = {
+    changelog = "https://github.com/lepture/mistune/blob/${src.tag}/docs/changes.rst";
     description = "Sane Markdown parser with useful plugins and renderers";
     homepage = "https://github.com/lepture/mistune";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
