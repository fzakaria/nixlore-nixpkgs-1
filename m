From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.awsiotsdk: init at 1.22.0
Date: Tue, 10 Sep 2024 09:19:43 +0000
Message-ID: <340961.patch.fb4c581e4109@nixpkgs.nixlore.dev>
In-Reply-To: <340961@nixpkgs.nixlore.dev>
References: <340961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340961/commits/fb4c581e410938fd39493f6428af8300a4965037
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next generation AWS IoT Client SDK for Python using the AWS Common Runtime

https://github.com/aws/aws-iot-device-sdk-python-v2
---
 .../python-modules/awsiotsdk/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/awsiotsdk/default.nix

diff --git a/pkgs/development/python-modules/awsiotsdk/default.nix b/pkgs/development/python-modules/awsiotsdk/default.nix
new file mode 100644
index 000000000000..080efc5476da
--- /dev/null
+++ b/pkgs/development/python-modules/awsiotsdk/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  awscrt,
+  boto3,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "awsiotsdk";
+  version = "1.22.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-iot-device-sdk-python-v2";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-2ZMNG+6yshEvjEpyN6uV62m11LZUrUHAzpRbm1foif0=";
+  };
+
+  pythonRelaxDeps = [ "awscrt" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ awscrt ];
+
+  nativeCheckInputs = [
+    boto3
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Those tests require a custom loader
+    "servicetests/"
+  ];
+
+  pythonImportsCheck = [ "awsiot" ];
+
+  meta = {
+    description = "Next generation AWS IoT Client SDK for Python using the AWS Common Runtime";
+    homepage = "https://github.com/aws/aws-iot-device-sdk-python-v2";
+    changelog = "https://github.com/aws/aws-iot-device-sdk-python-v2/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1390548108c6..6312d8dfd2db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1098,6 +1098,8 @@ self: super: with self; {
 
   awsiotpythonsdk = callPackage ../development/python-modules/awsiotpythonsdk { };
 
+  awsiotsdk = callPackage ../development/python-modules/awsiotsdk { };
+
   awsipranges = callPackage ../development/python-modules/awsipranges { };
 
   awslambdaric = callPackage ../development/python-modules/awslambdaric { };
