From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python312Packages.archinfo: clean-up
Date: Tue, 15 Apr 2025 21:49:39 +0000
Message-ID: <398997.patch.253052d4fc08@nixpkgs.nixlore.dev>
In-Reply-To: <398997@nixpkgs.nixlore.dev>
References: <398997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398997/commits/253052d4fc086238008decb7a3529d6080e5c3e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/archinfo/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index ea1c1aacf184..e9eae1bb4725 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -6,7 +6,6 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -14,7 +13,7 @@ buildPythonPackage rec {
   version = "9.2.149";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "angr";
@@ -25,18 +24,14 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = lib.optionals (pythonOlder "3.11") [ backports-strenum ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "archinfo" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = with lib; {
     description = "Classes with architecture-specific information";
     homepage = "https://github.com/angr/archinfo";
-    license = with licenses; [ bsd2 ];
+    license = licenses.bsd2;
     maintainers = with maintainers; [ fab ];
   };
 }
