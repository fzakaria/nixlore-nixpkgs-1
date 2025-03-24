From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.reflex-chakra: 0.6.3 -> 0.7.0
Date: Mon, 24 Mar 2025 22:10:20 +0000
Message-ID: <392890.patch.9d248114fa1d@nixpkgs.nixlore.dev>
In-Reply-To: <392890@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890/commits/9d248114fa1db17f3ff1dac35bcc2d0dfcb33dae
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex-chakra/releases/tag/v0.7.0
---
 .../python-modules/reflex-chakra/default.nix  | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/reflex-chakra/default.nix b/pkgs/development/python-modules/reflex-chakra/default.nix
index e197395d1d2a..b51b86d660c8 100644
--- a/pkgs/development/python-modules/reflex-chakra/default.nix
+++ b/pkgs/development/python-modules/reflex-chakra/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   poetry-core,
   pythonOlder,
+  reflex,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -20,22 +22,25 @@ buildPythonPackage rec {
     hash = "sha256-foIXPLWcxNf33y39BgiRpvwRnZOTcfAjhCvC4TD8ZMs=";
   };
 
-  pythonRemoveDeps = [
-    # Circular dependency
-    "reflex"
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    reflex
   ];
 
-  build-system = [ poetry-core ];
+  pythonImportsCheck = [ "reflex_chakra" ];
 
-  # pythonImportsCheck = [ "reflex_chakra" ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
+  # there are no "test_*.py" files, and the
+  # other files with `test_*` functions are not maintained it seems
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Chakra Implementation in Reflex";
     homepage = "https://github.com/reflex-dev/reflex-chakra";
     changelog = "https://github.com/reflex-dev/reflex-chakra/releases/tag/${src.tag}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
