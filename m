From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] python3Packages.azure-keyvault-securitydomain: init at 1.0.0b1
Date: Tue, 03 Jun 2025 07:06:07 +0000
Message-ID: <413503.patch.ebd6d1eaa34e@nixpkgs.nixlore.dev>
In-Reply-To: <413503@nixpkgs.nixlore.dev>
References: <413503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413503/commits/ebd6d1eaa34e7e6127c44d7ddc0ff304966a02e1
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../azure-keyvault-securitydomain/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix

diff --git a/pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix b/pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix
new file mode 100644
index 000000000000..419a82400344
--- /dev/null
+++ b/pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  azure-core,
+  isodate,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "azure-keyvault-securitydomain";
+  version = "1.0.0b1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "azure_keyvault_securitydomain";
+    inherit version;
+    hash = "sha256-MpGhked4qUfkso7QEyeJKpOu3PjgoN1nTPEWyxEEN3Y=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    azure-core
+    isodate
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "azure.keyvault.securitydomain"
+  ];
+
+  meta = {
+    description = "Microsoft Corporation Azure Keyvault Securitydomain Client Library for Python";
+    homepage = "https://pypi.org/project/azure-keyvault-securitydomain/1.0.0b1/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ katexochen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3aad48eeb4c9..b9e2debf67fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1295,6 +1295,10 @@ self: super: with self; {
 
   azure-keyvault-secrets = callPackage ../development/python-modules/azure-keyvault-secrets { };
 
+  azure-keyvault-securitydomain =
+    callPackage ../development/python-modules/azure-keyvault-securitydomain
+      { };
+
   azure-kusto-data = callPackage ../development/python-modules/azure-kusto-data { };
 
   azure-kusto-ingest = callPackage ../development/python-modules/azure-kusto-ingest { };
