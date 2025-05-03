From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.devolo-home-control-api: 0.18.3 -> 0.19.0
Date: Sat, 03 May 2025 13:12:14 +0000
Message-ID: <403916.patch.fa8fc3129292@nixpkgs.nixlore.dev>
In-Reply-To: <403916@nixpkgs.nixlore.dev>
References: <403916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403916/commits/fa8fc31292924e8f68863850730f86a0d2c9288e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/2Fake/devolo_home_control_api/blob/v0.19.0/docs/CHANGELOG.md
---
 .../devolo-home-control-api/default.nix       | 38 ++++++++++++++-----
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/devolo-home-control-api/default.nix b/pkgs/development/python-modules/devolo-home-control-api/default.nix
index b4f3ea395e0f..292138a10e7a 100644
--- a/pkgs/development/python-modules/devolo-home-control-api/default.nix
+++ b/pkgs/development/python-modules/devolo-home-control-api/default.nix
@@ -2,43 +2,60 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pytest-freezer,
   pytest-mock,
   pytestCheckHook,
+  python-dateutil,
   pythonOlder,
   requests,
+  requests-mock,
   setuptools-scm,
+  setuptools,
+  syrupy,
   websocket-client,
   zeroconf,
 }:
 
 buildPythonPackage rec {
   pname = "devolo-home-control-api";
-  version = "0.18.3";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
+  version = "0.19.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "2Fake";
     repo = "devolo_home_control_api";
-    rev = "v${version}";
-    hash = "sha256-4AyC1DDYtKl8SwJf75BbzoOAhbZXmBZ05ma9YmLzksM=";
+    tag = "v${version}";
+    hash = "sha256-eBJ6hdxUplc1poh7WFACWkyfReSdRSyCEoq2A6Sudgg=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    python-dateutil
     requests
     zeroconf
     websocket-client
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytest-freezer
     pytest-mock
+    pytestCheckHook
+    requests-mock
+    syrupy
+  ];
+
+  pytestFlags = [
+    "--snapshot-update"
   ];
 
-  # Disable test that requires network access
   disabledTests = [
+    # Disable test that requires network access
     "test__on_pong"
     "TestMprm"
   ];
@@ -48,7 +65,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library to work with devolo Home Control";
     homepage = "https://github.com/2Fake/devolo_home_control_api";
-    license = with licenses; [ gpl3Only ];
+    changelog = "https://github.com/2Fake/devolo_home_control_api/blob/${src.tag}/docs/CHANGELOG.md";
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
   };
 }
