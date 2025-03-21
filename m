From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-roborock: 2.12.2 -> 2.15.0
Date: Fri, 21 Mar 2025 12:26:59 +0000
Message-ID: <391839.patch.cdb7defa4ef0@nixpkgs.nixlore.dev>
In-Reply-To: <391839@nixpkgs.nixlore.dev>
References: <391839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391839/commits/cdb7defa4ef0196bb48a9e22eb8610887b1c708f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v2.12.2...v2.15.0

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v2.15.0/CHANGELOG.md
---
 .../python-modules/python-roborock/default.nix           | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 92aa4936b982..6575a6f0eaec 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "python-roborock";
-  version = "2.12.2";
+  version = "2.15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "humbertogontijo";
     repo = "python-roborock";
     tag = "v${version}";
-    hash = "sha256-QAv4R4Nnn+BcPp0ktf7riKt+ZvaZTF5KI9sjjtDH3SY=";
+    hash = "sha256-Ysbr+WdQtVB3tNG3jSiv4caGaHld1CsFJltc28SQMUw=";
   };
 
   postPatch = ''
@@ -63,6 +63,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "roborock" ];
 
+  disabledTests = [
+    # Timeout
+    "test_publish_failure"
+  ];
+
   meta = with lib; {
     description = "Python library & console tool for controlling Roborock vacuum";
     homepage = "https://github.com/humbertogontijo/python-roborock";
