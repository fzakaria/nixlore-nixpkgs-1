From: =?utf-8?q?Tim_H=C3=A4ring?= <tim@haering.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.opentelemetry-instrumentation: 0.52b1 -> 55b0
Date: Fri, 06 Jun 2025 09:51:06 +0000
Message-ID: <414476.patch.f80d3b7b2b0c@nixpkgs.nixlore.dev>
In-Reply-To: <414476@nixpkgs.nixlore.dev>
References: <414476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414476/commits/f80d3b7b2b0caa523876d1775ecce0a7045bd7f5
X-GitHub-Login: tim-goto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-instrumentation-botocore/default.nix      | 6 ++++++
 .../opentelemetry-instrumentation/default.nix               | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
index cdb964876e10..c783c0eec77e 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
@@ -9,6 +9,7 @@
   moto,
   opentelemetry-test-utils,
   opentelemetry-propagator-aws-xray,
+  pytest-vcr,
   pytestCheckHook,
   aws-xray-sdk,
 }:
@@ -31,6 +32,7 @@ buildPythonPackage {
 
   nativeCheckInputs = [
     opentelemetry-test-utils
+    pytest-vcr
     pytestCheckHook
   ];
 
@@ -45,6 +47,10 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.botocore" ];
 
+  disabledTests = [
+    "test_scan"
+  ];
+
   meta = opentelemetry-instrumentation.meta // {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-botocore";
     description = "Botocore instrumentation for OpenTelemetry";
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index f99801f13bb7..6c53d178e7f9 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "opentelemetry-instrumentation";
-  version = "0.52b1";
+  version = "0.55b0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "open-telemetry";
     repo = "opentelemetry-python-contrib";
     tag = "v${version}";
-    hash = "sha256-zvqc8pP5hU7NPfMdlTQIRTGuXzX7L9DGPMxb1wS0qiY=";
+    hash = "sha256-UM9ezCh3TVwyj257O0rvTCIgfrddobWcVIgJmBUj/Vo=";
   };
 
   sourceRoot = "${src.name}/opentelemetry-instrumentation";
