From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.smp: init at 3.3.1
Date: Tue, 11 Mar 2025 23:12:09 +0000
Message-ID: <389115.patch.81c4342563fe@nixpkgs.nixlore.dev>
In-Reply-To: <389115@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115/commits/81c4342563fe3e9b686d3919be5038db83b4f3bf
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 .../python-modules/smp/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/smp/default.nix

diff --git a/pkgs/development/python-modules/smp/default.nix b/pkgs/development/python-modules/smp/default.nix
new file mode 100644
index 000000000000..8f4ec2f8fe41
--- /dev/null
+++ b/pkgs/development/python-modules/smp/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  cbor2,
+  crcmod,
+  eval-type-backport,
+  pydantic,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "smp";
+  version = "3.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JPHutchins";
+    repo = "smp";
+    tag = version;
+    hash = "sha256-TjucQm07nbfuFrVOHGOVA/f1rQRQfU8ws8VVC+U/kp8=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    cbor2
+    crcmod
+    eval-type-backport
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "smp"
+  ];
+
+  meta = {
+    description = "Simple Management Protocol (SMP) for remotely managing MCU firmware";
+    homepage = "https://github.com/JPHutchins/smp";
+    changelog = "https://github.com/JPHutchins/smp/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ otavio ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 323fb7e029e9..607e0ec1757a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15852,6 +15852,8 @@ self: super: with self; {
 
   smolagents = callPackage ../development/python-modules/smolagents { };
 
+  smp = callPackage ../development/python-modules/smp { };
+
   smpp-pdu = callPackage ../development/python-modules/smpp-pdu { };
 
   smpplib = callPackage ../development/python-modules/smpplib { };
