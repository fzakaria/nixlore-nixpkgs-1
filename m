From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python313Packages.python-tado: 0.18.6 -> 0.18.9
Date: Thu, 03 Apr 2025 21:35:14 +0000
Message-ID: <395862.patch.4f2c4b72723e@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/4f2c4b72723e933475a341f898fc43d7ef10d07d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wmalgadey/PyTado/compare/refs/tags/0.18.6...0.18.9

Changelog: https://github.com/wmalgadey/PyTado/releases/tag/0.18.9
---
 pkgs/development/python-modules/python-tado/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 4f5e6b14ad6d..42ebdadce993 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -5,7 +5,6 @@
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   requests,
   responses,
   setuptools,
@@ -13,16 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-tado";
-  version = "0.18.6";
+  version = "0.18.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "wmalgadey";
     repo = "PyTado";
     tag = version;
-    hash = "sha256-pDT159TY1PEG3TLoIaNy5VVpIklclgOvFy4W5HKy7uM=";
+    hash = "sha256-zGz3ySD+7zkHY/+IS2Kfrp9Y64It+rrEF7ImwbZG7ks=";
   };
 
   build-system = [ setuptools ];
@@ -50,7 +47,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "PyTado" ];
 
   meta = with lib; {
-    description = "Python binding for Tado web API. Pythonize your central heating!";
+    description = "Python binding for Tado web API";
     homepage = "https://github.com/wmalgadey/PyTado";
     changelog = "https://github.com/wmalgadey/PyTado/releases/tag/${src.tag}";
     license = licenses.gpl3Plus;
