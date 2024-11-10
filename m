From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.amshan: init at 2.1.1
Date: Sun, 10 Nov 2024 20:03:49 +0000
Message-ID: <355055.patch.3978e1f7b149@nixpkgs.nixlore.dev>
In-Reply-To: <355055@nixpkgs.nixlore.dev>
References: <355055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355055/commits/3978e1f7b149f0416e49efe1e546eda172ff2ae3
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/toreamun/amshan
---
 .../python-modules/amshan/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/amshan/default.nix

diff --git a/pkgs/development/python-modules/amshan/default.nix b/pkgs/development/python-modules/amshan/default.nix
new file mode 100644
index 000000000000..82eaa056d876
--- /dev/null
+++ b/pkgs/development/python-modules/amshan/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  construct,
+  paho-mqtt,
+  pyserial-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "amshan";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "toreamun";
+    repo = "amshan";
+    rev = version;
+    hash = "sha256-aw0wTqb2s84STVUN55h6L926pXwaMSppBCfXZVb87w0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    construct
+    paho-mqtt
+    pyserial-asyncio
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "han" ];
+
+  meta = {
+    description = "Decode smart power meter data stream of Cosem HDLC frames used by MBUS";
+    longDescription = ''
+      The package has special support of formats for Aidon, Kaifa and Kamstrup
+      meters used in Norway and Sweden (AMS HAN).
+    '';
+    homepage = "https://github.com/toreamun/amshan";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 851b3f9c7d5b..b99f8d5a12d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -588,6 +588,8 @@ self: super: with self; {
 
   amqtt = callPackage ../development/python-modules/amqtt { };
 
+  amshan = callPackage ../development/python-modules/amshan { };
+
   anchor-kr = callPackage ../development/python-modules/anchor-kr { };
 
   ancp-bids = callPackage ../development/python-modules/ancp-bids { };
