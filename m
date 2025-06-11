From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/53] python3Packages.pysignalr: init at 1.3.0
Date: Wed, 11 Jun 2025 19:39:38 +0000
Message-ID: <415930.patch.3a80aea1328b@nixpkgs.nixlore.dev>
In-Reply-To: <415930@nixpkgs.nixlore.dev>
References: <415930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415930/commits/3a80aea1328b74b9b053b6c172a047999eee343e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysignalr/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysignalr/default.nix

diff --git a/pkgs/development/python-modules/pysignalr/default.nix b/pkgs/development/python-modules/pysignalr/default.nix
new file mode 100644
index 000000000000..1dd2ec3e5912
--- /dev/null
+++ b/pkgs/development/python-modules/pysignalr/default.nix
@@ -0,0 +1,53 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  docker,
+  fetchFromGitHub,
+  lib,
+  msgpack,
+  orjson,
+  poetry-core,
+  pytest-asyncio,
+  pytestCheckHook,
+  requests,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "pysignalr";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "baking-bad";
+    repo = "pysignalr";
+    tag = version;
+    hash = "sha256-3VZuS5q4b85Kuk2B00AeVpLGO232GN8tlfu6UaGmzjE=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    msgpack
+    orjson
+    websockets
+  ];
+
+  pythonImportsCheck = [ "pysignalr" ];
+
+  nativeCheckInputs = [
+    docker
+    pytest-asyncio
+    pytestCheckHook
+    requests
+  ];
+
+  meta = {
+    changelog = "https://github.com/baking-bad/pysignalr/blob/${src.tag}/CHANGELOG.md";
+    description = "Modern, reliable and async-ready client for SignalR protocol";
+    homepage = "https://github.com/baking-bad/pysignalr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 14cb710f929a..8291d2b76d67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13638,6 +13638,8 @@ self: super: with self; {
 
   pysignalclirestapi = callPackage ../development/python-modules/pysignalclirestapi { };
 
+  pysignalr = callPackage ../development/python-modules/pysignalr { };
+
   pysigset = callPackage ../development/python-modules/pysigset { };
 
   pysilero-vad = callPackage ../development/python-modules/pysilero-vad { };
