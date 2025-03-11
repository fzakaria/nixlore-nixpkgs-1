From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.smpclient: init at 4.4.2
Date: Tue, 11 Mar 2025 23:12:10 +0000
Message-ID: <389115.patch.38fb09df8032@nixpkgs.nixlore.dev>
In-Reply-To: <389115@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115/commits/38fb09df80322c6e0bffc45d71df3e072f64a321
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 .../python-modules/smpclient/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/smpclient/default.nix

diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
new file mode 100644
index 000000000000..7b51f0955b9d
--- /dev/null
+++ b/pkgs/development/python-modules/smpclient/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  async-timeout,
+  bleak,
+  intelhex,
+  pyserial,
+  smp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "smpclient";
+  version = "4.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "intercreate";
+    repo = "smpclient";
+    tag = version;
+    hash = "sha256-qbf0xGK1RYaeEIAsbkZ2cWj/MQrmVwm2IKmOkihxBDE=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    async-timeout
+    bleak
+    intelhex
+    pyserial
+    smp
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [
+    "smp"
+  ];
+
+  pythonImportsCheck = [
+    "smpclient"
+  ];
+
+  meta = {
+    description = "Simple Management Protocol (SMP) Client for remotely managing MCU firmware";
+    homepage = "https://github.com/intercreate/smpclient";
+    changelog = "https://github.com/intercreate/smpclient/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ otavio ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 607e0ec1757a..a72bd71169e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15854,6 +15854,8 @@ self: super: with self; {
 
   smp = callPackage ../development/python-modules/smp { };
 
+  smpclient = callPackage ../development/python-modules/smpclient { };
+
   smpp-pdu = callPackage ../development/python-modules/smpp-pdu { };
 
   smpplib = callPackage ../development/python-modules/smpplib { };
