From: "Toomoch" <vallsfustearnau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.huawei-solar: init at 2.3.0
Date: Sun, 01 Dec 2024 18:45:04 +0000
Message-ID: <360835.patch.6e1b99d52d03@nixpkgs.nixlore.dev>
In-Reply-To: <360835@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835/commits/6e1b99d52d034794988446e1f7d0f36a67ee8289
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/huawei-solar/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/huawei-solar/default.nix

diff --git a/pkgs/development/python-modules/huawei-solar/default.nix b/pkgs/development/python-modules/huawei-solar/default.nix
new file mode 100644
index 000000000000..324e70c6af0c
--- /dev/null
+++ b/pkgs/development/python-modules/huawei-solar/default.nix
@@ -0,0 +1,54 @@
+{
+  backoff,
+  buildPythonPackage,
+  fetchFromGitLab,
+  lib,
+  hatchling,
+  hatch-vcs,
+  pytz,
+  pymodbus,
+  pyserial-asyncio,
+  typing-extensions,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "huawei-solar";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "Emilv2";
+    repo = "huawei-solar";
+    rev = version;
+    hash = "sha256-PcpyyEH3Ad9oyr4aPlUgxU5S/NPoIDUZj+Ncs7FXhVA=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    backoff
+    pytz
+    pymodbus
+    typing-extensions
+    pyserial-asyncio
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Python library for connecting to Huawei SUN2000 Inverters over Modbus";
+    homepage = "https://gitlab.com/Emilv2/huawei-solar/";
+    changelog = "https://gitlab.com/Emilv2/huawei-solar/-/tags/${version}";
+    maintainers = with maintainers; [ Toomoch ];
+    license = licenses.agpl3Only;
+    broken = lib.versionAtLeast pymodbus.version "3.7.0";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c73c7c7651c6..28cd2dcb0a46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6066,6 +6066,8 @@ self: super: with self; {
 
   huawei-lte-api = callPackage ../development/python-modules/huawei-lte-api { };
 
+  huawei-solar = callPackage ../development/python-modules/huawei-solar { };
+
   huepy = callPackage ../development/python-modules/huepy { };
 
   huey = callPackage ../development/python-modules/huey { };
