From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyzabbix: init at 1.3.1
Date: Mon, 08 Jan 2024 20:17:34 +0000
Message-ID: <279669.patch.bae96abd0516@nixpkgs.nixlore.dev>
In-Reply-To: <279669@nixpkgs.nixlore.dev>
References: <279669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279669/commits/bae96abd0516a26b9eab0fe3648c5ff5d41c63a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to interact with the Zabbix API

https://github.com/lukecyca/pyzabbix
---
 .../python-modules/pyzabbix/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyzabbix/default.nix

diff --git a/pkgs/development/python-modules/pyzabbix/default.nix b/pkgs/development/python-modules/pyzabbix/default.nix
new file mode 100644
index 000000000000..ae695f6f8684
--- /dev/null
+++ b/pkgs/development/python-modules/pyzabbix/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, packaging
+, pythonOlder
+, requests
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pyzabbix";
+  version = "1.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "lukecyca";
+    repo = "pyzabbix";
+    rev = "refs/tags/${version}";
+    hash = "sha256-2yCbxPUlbTrtjD9eKmkw0fKnjiwPzmjIo5vKGv4aerU=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    packaging
+    requests
+  ];
+
+  # Tests require a running Zabbix instance
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pyzabbix"
+  ];
+
+  meta = with lib; {
+    description = "Module to interact with the Zabbix API";
+    homepage = "https://github.com/lukecyca/pyzabbix";
+    changelog = "https://github.com/lukecyca/pyzabbix/blob/${version}/CHANGELOG.md";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef66c1202c3f..2825f49e0438 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12134,6 +12134,8 @@ self: super: with self; {
 
   pyyardian = callPackage ../development/python-modules/pyyardian { };
 
+  pyzabbix = callPackage ../development/python-modules/pyzabbix { };
+
   pyzerproc = callPackage ../development/python-modules/pyzerproc { };
 
   pyzmq = callPackage ../development/python-modules/pyzmq { };
