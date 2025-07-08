From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.coinbase-advanced-py: init at 1.8.2
Date: Tue, 08 Jul 2025 04:25:28 +0000
Message-ID: <423387.patch.1775ff17f804@nixpkgs.nixlore.dev>
In-Reply-To: <423387@nixpkgs.nixlore.dev>
References: <423387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423387/commits/1775ff17f8041a5413aeb72ed675153d9baabff6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coinbase-advanced-py/default.nix          | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/coinbase-advanced-py/default.nix

diff --git a/pkgs/development/python-modules/coinbase-advanced-py/default.nix b/pkgs/development/python-modules/coinbase-advanced-py/default.nix
new file mode 100644
index 000000000000..5f42baa0f228
--- /dev/null
+++ b/pkgs/development/python-modules/coinbase-advanced-py/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  pythonRelaxDepsHook,
+  requests,
+  cryptography,
+  pyjwt,
+  websockets,
+  backoff,
+  pytestCheckHook,
+  requests-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "coinbase-advanced-py";
+  version = "1.8.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "coinbase";
+    repo = "coinbase-advanced-py";
+    tag = "v${version}";
+    hash = "sha256-1XJ4QnFJVSbSCfkB16+UTARXqhlsy36Db3S6ju6nJUY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "websockets"
+  ];
+
+  dependencies = [
+    requests
+    cryptography
+    pyjwt
+    websockets
+    backoff
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [
+    "coinbase"
+    "coinbase.rest"
+    "coinbase.websocket"
+  ];
+
+  disabledTestPaths = [
+    # WebSocket tests fail due to API changes in websockets >= 14.0
+    "tests/websocket/"
+  ];
+
+  meta = {
+    description = "Coinbase Advanced API Python SDK";
+    homepage = "https://github.com/coinbase/coinbase-advanced-py";
+    changelog = "https://github.com/coinbase/coinbase-advanced-py/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 577faeab5382..d603992850ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2727,6 +2727,8 @@ self: super: with self; {
 
   coiled = callPackage ../development/python-modules/coiled { };
 
+  coinbase-advanced-py = callPackage ../development/python-modules/coinbase-advanced-py { };
+
   coincurve = callPackage ../development/python-modules/coincurve { inherit (pkgs) secp256k1; };
 
   coinmetrics-api-client = callPackage ../development/python-modules/coinmetrics-api-client { };
