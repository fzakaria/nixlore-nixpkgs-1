From: "Mikut" <mikut@mikut.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.azure-iot-device: init at 2.14.0
Date: Sat, 05 Oct 2024 23:11:49 +0000
Message-ID: <346752.patch.a4fbdf4c4d03@nixpkgs.nixlore.dev>
In-Reply-To: <346752@nixpkgs.nixlore.dev>
References: <346752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346752/commits/a4fbdf4c4d034ff2f742754ac5d914ad98bdcac2
X-GitHub-Login: Mikutut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-iot-device is a dependency of azure-iot extension for Azure CLI
---
 .../azure-iot-device/default.nix              | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/azure-iot-device/default.nix

diff --git a/pkgs/development/python-modules/azure-iot-device/default.nix b/pkgs/development/python-modules/azure-iot-device/default.nix
new file mode 100644
index 000000000000..cae7ceb73efc
--- /dev/null
+++ b/pkgs/development/python-modules/azure-iot-device/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+
+  setuptools,
+
+  urllib3,
+  deprecation,
+  paho-mqtt,
+  requests,
+  requests-unixsocket2,
+  janus,
+  pysocks,
+  typing-extensions,
+}:
+buildPythonPackage rec {
+  pname = "azure-iot-device";
+  version = "2.14.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "azure_iot_device";
+    hash = "sha256-ttSNSTLCQAJXNqzlRMTnG8SaFXasmY6h3neK+CSW/84=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    urllib3
+    deprecation
+    paho-mqtt
+    requests
+    requests-unixsocket2
+    janus
+    pysocks
+    typing-extensions
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "azure.iot.device"
+    "azure.iot.device.aio"
+  ];
+
+  meta = with lib; {
+    description = "Microsoft Azure IoT Device Library for Python";
+    homepage = "https://github.com/Azure/azure-iot-sdk-python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mikut ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d64ca82105b8..5e7f0b9b5222 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1157,6 +1157,8 @@ self: super: with self; {
 
   azure-identity = callPackage ../development/python-modules/azure-identity { };
 
+  azure-iot-device = callPackage ../development/python-modules/azure-iot-device { };
+
   azure-keyvault = callPackage ../development/python-modules/azure-keyvault { };
 
   azure-keyvault-administration = callPackage ../development/python-modules/azure-keyvault-administration { };
