From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.azure-monitor-query: init 1.3.0
Date: Sat, 13 Jul 2024 14:50:57 +0000
Message-ID: <326840.patch.4a82d0ec254c@nixpkgs.nixlore.dev>
In-Reply-To: <326840@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840/commits/4a82d0ec254cf4f1d7bb74e8905b27e78cf65c4f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Azure/azure-sdk-for-python/releases/tag/azure-monitor-query_1.3.0
---
 .../azure-monitor-query/default.nix           | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-monitor-query/default.nix

diff --git a/pkgs/development/python-modules/azure-monitor-query/default.nix b/pkgs/development/python-modules/azure-monitor-query/default.nix
new file mode 100644
index 000000000000..775bb82180e3
--- /dev/null
+++ b/pkgs/development/python-modules/azure-monitor-query/default.nix
@@ -0,0 +1,42 @@
+{
+  azure-cli,
+  azure-core,
+  buildPythonPackage,
+  fetchPypi,
+  isodate,
+  lib,
+  setuptools,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-monitor-query";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-629Un2FJr0SExRq/m7tmEjn1eBRfi+9lSFWXbu9CL+Y=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  dependencies = [
+    azure-core
+    isodate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "azure"
+    "azure.monitor.query"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-monitor-query_${version}/sdk/monitor/azure-monitor-query/CHANGELOG.md";
+    description = "Microsoft Azure Monitor Query Client Library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/monitor/azure-monitor-query";
+    license = lib.licenses.mit;
+    maintainers = azure-cli.meta.maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9dd3feb96ed2..759baf18741f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1302,6 +1302,8 @@ self: super: with self; {
 
   azure-monitor-ingestion = callPackage ../development/python-modules/azure-monitor-ingestion { };
 
+  azure-monitor-query = callPackage ../development/python-modules/azure-monitor-query { };
+
   azure-multiapi-storage = callPackage ../development/python-modules/azure-multiapi-storage { };
 
   azure-nspkg = callPackage ../development/python-modules/azure-nspkg { };
