From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.time-machine: remove obsolete elements
Date: Wed, 22 May 2024 22:17:18 +0000
Message-ID: <313808.patch.031a4768a119@nixpkgs.nixlore.dev>
In-Reply-To: <313808@nixpkgs.nixlore.dev>
References: <313808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313808/commits/031a4768a119d206ab2a010047d16be5069c1d3e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/time-machine/default.nix   | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index ccb3cac8f06f..ba409f126f5d 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -2,12 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
+  pytestCheckHook,
+  python-dateutil,
   pythonOlder,
   setuptools,
-  backports-zoneinfo,
-  python-dateutil,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -15,24 +13,22 @@ buildPythonPackage rec {
   version = "2.14.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "adamchainz";
-    repo = pname;
-    rev = version;
+    repo = "time-machine";
+    rev = "refs/tags/${version}";
     hash = "sha256-NBqcVjZs2R5IWnwlEg26V3gBQVUDdM2ZIK7DMg372G4=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    python-dateutil
-  ] ++ lib.optionals (pythonOlder "3.9") [ backports-zoneinfo ];
+  dependencies = [ python-dateutil ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.9") [
+  disabledTests = [
     # https://github.com/adamchainz/time-machine/issues/405
     "test_destination_string_naive"
     # Assertion Errors related to Africa/Addis_Ababa
@@ -45,8 +41,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "time_machine" ];
 
   meta = with lib; {
-    changelog = "https://github.com/adamchainz/time-machine/blob/${src.rev}/CHANGELOG.rst";
     description = "Travel through time in your tests";
+    changelog = "https://github.com/adamchainz/time-machine/blob/${src.rev}/CHANGELOG.rst";
     homepage = "https://github.com/adamchainz/time-machine";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
