From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-instrumentation-botocore: init at 0.47b0
Date: Thu, 10 Oct 2024 08:31:58 +0000
Message-ID: <347693.patch.e740696edc7b@nixpkgs.nixlore.dev>
In-Reply-To: <347693@nixpkgs.nixlore.dev>
References: <347693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347693/commits/e740696edc7ba0ec621c4059ec01d83bca66750c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
new file mode 100644
index 000000000000..caa6d327dfeb
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  hatchling,
+  opentelemetry-api,
+  opentelemetry-instrumentation,
+  opentelemetry-semantic-conventions,
+  botocore,
+  moto,
+  opentelemetry-test-utils,
+  opentelemetry-propagator-aws-xray,
+  pytestCheckHook,
+  aws-xray-sdk,
+}:
+
+buildPythonPackage rec {
+  inherit (opentelemetry-instrumentation) version src;
+  pname = "opentelemetry-instrumentation-botocore";
+  pyproject = true;
+
+  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-botocore";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-propagator-aws-xray
+    opentelemetry-semantic-conventions
+  ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    aws-xray-sdk
+    moto
+  ];
+
+  optional-dependencies = {
+    instruments = [ botocore ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.botocore" ];
+
+  meta = opentelemetry-instrumentation.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-botocore";
+    description = "Botocore instrumentation for OpenTelemetry";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7b7b2892cd2..56a6ea35693a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9401,6 +9401,8 @@ self: super: with self; {
 
   opentelemetry-instrumentation-celery = callPackage ../development/python-modules/opentelemetry-instrumentation-celery { };
 
+  opentelemetry-instrumentation-botocore = callPackage ../development/python-modules/opentelemetry-instrumentation-botocore { };
+
   opentelemetry-instrumentation-dbapi = callPackage ../development/python-modules/opentelemetry-instrumentation-dbapi { };
 
   opentelemetry-instrumentation-django = callPackage ../development/python-modules/opentelemetry-instrumentation-django { };
