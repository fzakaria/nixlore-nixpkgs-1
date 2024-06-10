From: "Andrei Mahalean" <andrei@maha.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] azure-ai-textanalytics: init at 5.3.0
Date: Mon, 10 Jun 2024 14:02:28 +0000
Message-ID: <318810.patch.d9ceff13d81e@nixpkgs.nixlore.dev>
In-Reply-To: <318810@nixpkgs.nixlore.dev>
References: <318810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318810/commits/d9ceff13d81e7d0bf81be24bcddaabb862b18cbf
X-GitHub-Login: mahalel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-ai-textanalytics/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-ai-textanalytics/default.nix

diff --git a/pkgs/development/python-modules/azure-ai-textanalytics/default.nix b/pkgs/development/python-modules/azure-ai-textanalytics/default.nix
new file mode 100644
index 000000000000..3be205b7f5b4
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-textanalytics/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  azure-core,
+  azure-common,
+  buildPythonPackage,
+  fetchPypi,
+  isodate,
+  pythonOlder,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-ai-textanalytics";
+  version = "5.3.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "zip";
+    sha256 = "4f7d067d5bb08422599ca6175510d39b0911c711301647e5f18e904a5027bf58";
+  };
+
+
+  propagatedBuildInputs = [
+    azure-core
+    azure-common
+    isodate
+    typing-extensions
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonNamespaces = [ "azure.ai" ];
+
+  pythonImportsCheck = [ "azure.ai.textanalytics" ];
+
+  meta = with lib; {
+    description = "Microsoft Azure Text Analytics Client Library for Python";
+    homepage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/textanalytics/azure-ai-textanalytics";
+    changelog = "https://github.com/Azure/azure-sdk-for-python/blob/azure-ai-textanalytics_${version}/sdk/textanalytics/azure-ai-textanalytics/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+       mahalel     
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 24e000dbea59..a56810d97f2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1074,6 +1074,8 @@ self: super: with self; {
 
   axisregistry = callPackage ../development/python-modules/axisregistry { };
 
+  azure-ai-textanalytics = callPackage ../development/python-modules/azure-ai-textanalytics { };
+
   azure-appconfiguration = callPackage ../development/python-modules/azure-appconfiguration { };
 
   azure-applicationinsights = callPackage ../development/python-modules/azure-applicationinsights { };
