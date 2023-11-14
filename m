From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-ai-formrecognizer: init at 3.3.1
Date: Tue, 14 Nov 2023 10:11:25 +0000
Message-ID: <267415.patch.76b5f1fc013e@nixpkgs.nixlore.dev>
In-Reply-To: <267415@nixpkgs.nixlore.dev>
References: <267415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267415/commits/76b5f1fc013e4159d0664da50b21365a0415c510
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-ai-formrecognizer/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-ai-formrecognizer/default.nix

diff --git a/pkgs/development/python-modules/azure-ai-formrecognizer/default.nix b/pkgs/development/python-modules/azure-ai-formrecognizer/default.nix
new file mode 100644
index 000000000000..b4b4cabd588f
--- /dev/null
+++ b/pkgs/development/python-modules/azure-ai-formrecognizer/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, azure-common
+, azure-core
+, msrest
+}:
+
+buildPythonPackage rec {
+  pname = "azure-ai-formrecognizer";
+  version = "3.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vV92TMQ4UpWJpOfSlVoioIg8fNzikc8UpToNkHnDQns=";
+  };
+
+  propagatedBuildInputs = [
+    azure-common
+    azure-core
+    msrest
+  ];
+
+  pythonImportsCheck = [ "azure.ai.formrecognizer" ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Microsoft Azure Form Recognizer Client Library for Python";
+    homepage = " https://github.com/Azure/azure-sdk-for-python ";
+    license = licenses.mit;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 311415f7c3d4..93fead89c5c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -989,6 +989,8 @@ self: super: with self; {
 
   axis = callPackage ../development/python-modules/axis { };
 
+  azure-ai-formrecognizer = callPackage ../development/python-modules/azure-ai-formrecognizer { };
+
   azure-appconfiguration = callPackage ../development/python-modules/azure-appconfiguration { };
 
   azure-applicationinsights = callPackage ../development/python-modules/azure-applicationinsights { };
