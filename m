From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.albucore: 0.0.17 -> 0.0.19
Date: Sun, 20 Oct 2024 17:30:59 +0000
Message-ID: <350066.patch.904064720c40@nixpkgs.nixlore.dev>
In-Reply-To: <350066@nixpkgs.nixlore.dev>
References: <350066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350066/commits/904064720c402671e165e1c913dc98e0870b424d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/albumentations-team/albucore/compare/refs/tags/0.0.17...0.0.19

Changelog: https://github.com/albumentations-team/albucore/releases/tag/0.0.18
           https://github.com/albumentations-team/albucore/releases/tag/0.0.19
---
 pkgs/development/python-modules/albucore/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/albucore/default.nix b/pkgs/development/python-modules/albucore/default.nix
index 07f2e3f4ce72..285c643038d7 100644
--- a/pkgs/development/python-modules/albucore/default.nix
+++ b/pkgs/development/python-modules/albucore/default.nix
@@ -7,21 +7,21 @@
   pytestCheckHook,
   numpy,
   opencv4,
-  typing-extensions,
+  stringzilla,
 }:
 
 buildPythonPackage rec {
   pname = "albucore";
-  version = "0.0.17";
+  version = "0.0.19";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "albumentations-team";
     repo = "albucore";
     rev = "refs/tags/${version}";
-    hash = "sha256-9fv5jewfL3JKhZyD0YS1WDNZ7wWt+8iF2DcygCOl168=";
+    hash = "sha256-GwT7Py7pKbpHxx4avj37/hRjSJXdH5uBU11nCITysVw=";
   };
 
   pythonRemoveDeps = [ "opencv-python" ];
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   dependencies = [
     numpy
     opencv4
-    typing-extensions
+    stringzilla
   ];
 
   pythonImportsCheck = [ "albucore" ];
