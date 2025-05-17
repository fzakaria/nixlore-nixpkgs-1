From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.wheel-filename: refactor
Date: Sat, 17 May 2025 22:20:07 +0000
Message-ID: <408169.patch.e418f1115975@nixpkgs.nixlore.dev>
In-Reply-To: <408169@nixpkgs.nixlore.dev>
References: <408169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408169/commits/e418f1115975a85c7634cdf5355090cc24190058
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e7d5974b862d6ffa7ebd84e8abdfc1d42f8f7ea)
---
 .../python-modules/wheel-filename/default.nix   | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/wheel-filename/default.nix b/pkgs/development/python-modules/wheel-filename/default.nix
index b1e1241a1f48..94099401fbbd 100644
--- a/pkgs/development/python-modules/wheel-filename/default.nix
+++ b/pkgs/development/python-modules/wheel-filename/default.nix
@@ -2,18 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+  hatchling,
   pytest-cov-stub,
+  pytestCheckHook,
   pythonOlder,
-  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "wheel-filename";
   version = "1.4.2";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "jwodder";
@@ -22,9 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-KAuUrrSq6HJAy+5Gj6svI4M6oV6Fsle1A79E2q2FKW8=";
   };
 
-  nativeBuildInputs = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -35,9 +33,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Parse wheel filenames";
-    mainProgram = "wheel-filename";
     homepage = "https://github.com/jwodder/wheel-filename";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/wheelodex/wheel-filename/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with lib.maintainers; [ ayazhafiz ];
+    mainProgram = "wheel-filename";
   };
 }
