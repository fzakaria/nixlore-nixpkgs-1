From: =?utf-8?q?T=C3=A9rence_Chateign=C3=A9?= <terence.chateigne@theodo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sso-util: init at 4.33.0
Date: Fri, 06 Dec 2024 14:54:51 +0000
Message-ID: <362442.patch.c2681f24852a@nixpkgs.nixlore.dev>
In-Reply-To: <362442@nixpkgs.nixlore.dev>
References: <362442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362442/commits/c2681f24852a34c46d86082bbd0a9f5c08244fb1
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-sso-util/package.nix      | 43 +++++++++++++++++++
 .../aws-error-utils/default.nix               | 38 ++++++++++++++++
 .../python-modules/aws-sso-lib/default.nix    | 40 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 4 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-sso-util/package.nix
 create mode 100644 pkgs/development/python-modules/aws-error-utils/default.nix
 create mode 100644 pkgs/development/python-modules/aws-sso-lib/default.nix

diff --git a/pkgs/by-name/aw/aws-sso-util/package.nix b/pkgs/by-name/aw/aws-sso-util/package.nix
new file mode 100644
index 000000000000..c083f6254933
--- /dev/null
+++ b/pkgs/by-name/aw/aws-sso-util/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "aws-sso-util";
+  version = "4.33.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "aws_sso_util";
+    inherit version;
+    hash = "sha256-5I1/WRFENFDSjhrBYT+BuaoVursbIFW0Ux34fbQ6Cd8=";
+  };
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    aws-error-utils
+    aws-sso-lib
+    boto3
+    click
+    jsonschema
+    python-dateutil
+    pyyaml
+    requests
+  ];
+
+  meta = {
+    description = "Utilities to make AWS SSO easier";
+    homepage = "https://pypi.org/project/aws-sso-util/";
+    downloadPage = "https://pypi.org/project/aws-sso-util/#files";
+    changelog = "https://github.com/benkehoe/aws-sso-util/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cterence ];
+    mainProgram = "aws-sso-util";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/aws-error-utils/default.nix b/pkgs/development/python-modules/aws-error-utils/default.nix
new file mode 100644
index 000000000000..ed4de1388093
--- /dev/null
+++ b/pkgs/development/python-modules/aws-error-utils/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  botocore,
+}:
+
+buildPythonPackage rec {
+  pname = "aws-error-utils";
+  version = "2.7.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "aws_error_utils";
+    inherit version;
+    hash = "sha256-BxB68qLCZwbNlSW3/77UPy0HtQ0n45+ekVbBGy6ZPJc=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    botocore
+  ];
+
+  pythonImportsCheck = [
+    "aws_error_utils"
+  ];
+
+  meta = {
+    description = "Error-handling functions for boto3/botocore";
+    homepage = "https://pypi.org/project/aws-error-utils/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cterence ];
+  };
+}
diff --git a/pkgs/development/python-modules/aws-sso-lib/default.nix b/pkgs/development/python-modules/aws-sso-lib/default.nix
new file mode 100644
index 000000000000..21afcf8aab8f
--- /dev/null
+++ b/pkgs/development/python-modules/aws-sso-lib/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  aws-error-utils,
+  boto3,
+}:
+
+buildPythonPackage rec {
+  pname = "aws-sso-lib";
+  version = "1.14.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "aws_sso_lib";
+    inherit version;
+    hash = "sha256-sCA6ZMy2a6ePme89DrZpr/57wyP2q5yqyX81whoDzqU=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    aws-error-utils
+    boto3
+  ];
+
+  pythonImportsCheck = [
+    "aws_sso_lib"
+  ];
+
+  meta = {
+    description = "Library to make AWS SSO easier";
+    homepage = "https://pypi.org/project/aws-sso-lib/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cterence ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b493f35e4161..2c3975e969dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1105,6 +1105,8 @@ self: super: with self; {
 
   aws-encryption-sdk = callPackage ../development/python-modules/aws-encryption-sdk { };
 
+  aws-error-utils = callPackage ../development/python-modules/aws-error-utils { };
+
   aws-lambda-builders = callPackage ../development/python-modules/aws-lambda-builders { };
 
   aws-request-signer = callPackage ../development/python-modules/aws-request-signer { };
@@ -1113,6 +1115,8 @@ self: super: with self; {
 
   aws-secretsmanager-caching = callPackage ../development/python-modules/aws-secretsmanager-caching { };
 
+  aws-sso-lib = callPackage ../development/python-modules/aws-sso-lib { };
+
   aws-xray-sdk = callPackage ../development/python-modules/aws-xray-sdk { };
 
   awscrt = callPackage ../development/python-modules/awscrt {
