From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.tappy: implement style suggestions
Date: Thu, 20 Mar 2025 20:36:25 +0000
Message-ID: <391655.patch.b7799f56942d@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/b7799f56942d0fc02f99d21eb8692aba6b5c4bd3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tappy/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tappy/default.nix b/pkgs/development/python-modules/tappy/default.nix
index 670e29f69238..16dadf91462b 100644
--- a/pkgs/development/python-modules/tappy/default.nix
+++ b/pkgs/development/python-modules/tappy/default.nix
@@ -8,10 +8,12 @@
   more-itertools,
   pytestCheckHook,
 }:
-
-buildPythonPackage rec {
-  pname = "tap.py";
+let
   version = "3.2.1";
+in
+buildPythonPackage {
+  pname = "tap.py";
+  inherit version;
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -37,12 +39,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "tap" ];
 
-  meta = with lib; {
+  meta = {
     description = "Set of tools for working with the Test Anything Protocol (TAP) in Python";
     homepage = "https://github.com/python-tap/tappy";
     changelog = "https://tappy.readthedocs.io/en/latest/releases.html";
     mainProgram = "tappy";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ ];
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ];
   };
 }
