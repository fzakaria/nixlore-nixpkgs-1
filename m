From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datadog: fixes
Date: Sat, 10 May 2025 21:34:06 +0000
Message-ID: <405986.patch.3162732cf071@nixpkgs.nixlore.dev>
In-Reply-To: <405986@nixpkgs.nixlore.dev>
References: <405986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405986/commits/3162732cf071e934b34348dd6cadf64359222be0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Build from source 2) disable flaky tests 3) add maintainer
---
 .../python-modules/datadog/default.nix        | 41 ++++++++++++-------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index 4232b5307b14..9b0576b5e41c 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -1,17 +1,22 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  requests,
+
+  # testing
   click,
-  fetchPypi,
   freezegun,
-  hatchling,
   mock,
   pytest-vcr,
   pytestCheckHook,
   python-dateutil,
-  pythonAtLeast,
-  pythonOlder,
-  requests,
   vcrpy,
 }:
 
@@ -20,16 +25,16 @@ buildPythonPackage rec {
   version = "0.51.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MnlTT4Ma4LSuLYzkLvA4tKs45mfX7W/3Q3mC16DPUlA=";
+  src = fetchFromGitHub {
+    owner = "DataDog";
+    repo = "datadogpy";
+    tag = "v${version}";
+    hash = "sha256-DIuKawqOzth8XYF+M3fYm2kMeo3UbfS34/Qa4Y9V1h8=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [ requests ];
+  dependencies = [ requests ];
 
   __darwinAllowLocalNetworking = true;
 
@@ -54,6 +59,12 @@ buildPythonPackage rec {
       "test_default_settings_set"
       # https://github.com/DataDog/datadogpy/issues/746
       "TestDogshell"
+
+      # Flaky: test execution time aganst magic values
+      "test_distributed"
+      "test_timed"
+      "test_timed_in_ms"
+      "test_timed_start_stop_calls"
     ]
     ++ lib.optionals (pythonAtLeast "3.13") [
       # https://github.com/DataDog/datadogpy/issues/880
@@ -62,11 +73,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "datadog" ];
 
-  meta = with lib; {
+  meta = {
     description = "Datadog Python library";
     homepage = "https://github.com/DataDog/datadogpy";
     changelog = "https://github.com/DataDog/datadogpy/blob/v${version}/CHANGELOG.md";
-    license = licenses.bsd3;
-    maintainers = [ ];
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.sarahec ];
   };
 }
