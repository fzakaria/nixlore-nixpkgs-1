From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/61] python313Packages.sensorpush-api init at 2.1.1
Date: Sun, 02 Mar 2025 20:04:06 +0000
Message-ID: <386461.patch.d8bed5f0c290@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/d8bed5f0c290047e4d0aa2375a3fcd3ff62fbd4b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sensorpush-api/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/sensorpush-api/default.nix

diff --git a/pkgs/development/python-modules/sensorpush-api/default.nix b/pkgs/development/python-modules/sensorpush-api/default.nix
new file mode 100644
index 000000000000..ec0a254577ba
--- /dev/null
+++ b/pkgs/development/python-modules/sensorpush-api/default.nix
@@ -0,0 +1,55 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pydantic,
+  pytestCheckHook,
+  python-dateutil,
+  setuptools,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "sensorpush-api";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sstallion";
+    repo = "sensorpush-api";
+    tag = "v${version}";
+    hash = "sha256-Gkvd0MbySk4jdl+hJd0wFGqj2/qOkq/jThe+5b4n0XM=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "urllib3"
+  ];
+
+  pythonRemoveDeps = [
+    "aenum" # https://github.com/sstallion/sensorpush-api/pull/3
+  ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+    python-dateutil
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "sensorpush_api" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/sstallion/sensorpush-api/blob/${src.tag}/CHANGELOG.md";
+    description = "SensorPush Public API for Python";
+    homepage = "https://github.com/sstallion/sensorpush-api";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a80989958fc..8d7a8c9d6889 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14964,6 +14964,8 @@ self: super: with self; {
 
   sensorpro-ble = callPackage ../development/python-modules/sensorpro-ble { };
 
+  sensorpush-api = callPackage ../development/python-modules/sensorpush-api { };
+
   sensorpush-ble = callPackage ../development/python-modules/sensorpush-ble { };
 
   sensoterra = callPackage ../development/python-modules/sensoterra { };
