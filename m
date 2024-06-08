From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bthome-ble: 3.9.1 -> 3.9.3
Date: Sat, 08 Jun 2024 08:58:06 +0000
Message-ID: <318221.patch.015e9f334487@nixpkgs.nixlore.dev>
In-Reply-To: <318221@nixpkgs.nixlore.dev>
References: <318221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318221/commits/015e9f334487cce392e05ebed3421082d91b5397
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bthome-ble/compare/refs/tags/v3.9.1...v3.9.3

Changelog: https://github.com/bluetooth-devices/bthome-ble/blob/v3.9.3/CHANGELOG.md
---
 .../python-modules/bthome-ble/default.nix     | 10 ++--
 .../bthome-ble/habluetooth-3.0-compat.patch   | 48 -------------------
 2 files changed, 3 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bthome-ble/habluetooth-3.0-compat.patch

diff --git a/pkgs/development/python-modules/bthome-ble/default.nix b/pkgs/development/python-modules/bthome-ble/default.nix
index 97020e27a997..f070417ff7ed 100644
--- a/pkgs/development/python-modules/bthome-ble/default.nix
+++ b/pkgs/development/python-modules/bthome-ble/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "bthome-ble";
-  version = "3.9.1";
+  version = "3.9.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,13 +23,9 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "bthome-ble";
     rev = "refs/tags/v${version}";
-    hash = "sha256-v3SzzbdWRJISuF1THHlrvci4b+H1Zw/0e5iSEB0Scvw=";
+    hash = "sha256-T6R3w8ZatgB73/rM5GLS9dBp3E1rvbqHo+QS6GHHI4w=";
   };
 
-  patches = [
-    ./habluetooth-3.0-compat.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail " --cov=bthome_ble --cov-report=term-missing:skip-covered" ""
@@ -53,7 +49,7 @@ buildPythonPackage rec {
     description = "Library for BThome BLE devices";
     homepage = "https://github.com/Bluetooth-Devices/bthome-ble";
     changelog = "https://github.com/bluetooth-devices/bthome-ble/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
diff --git a/pkgs/development/python-modules/bthome-ble/habluetooth-3.0-compat.patch b/pkgs/development/python-modules/bthome-ble/habluetooth-3.0-compat.patch
deleted file mode 100644
index 5e31475dd9dc..000000000000
--- a/pkgs/development/python-modules/bthome-ble/habluetooth-3.0-compat.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/tests/test_parser_v1.py b/tests/test_parser_v1.py
-index d717263..bb03d80 100644
---- a/tests/test_parser_v1.py
-+++ b/tests/test_parser_v1.py
-@@ -77,6 +77,7 @@ def bytes_to_service_info(
-         advertisement=None,
-         connectable=False,
-         time=ADVERTISEMENT_TIME,
-+        tx_power=None,
-     )
- 
- 
-@@ -96,6 +97,7 @@ def bytes_to_encrypted_service_info(
-         advertisement=None,
-         connectable=False,
-         time=ADVERTISEMENT_TIME,
-+        tx_power=None,
-     )
- 
- 
-@@ -1195,6 +1197,7 @@ def test_bthome_multiple_uuids(caplog):
-         advertisement=None,
-         connectable=False,
-         time=ADVERTISEMENT_TIME,
-+        tx_power=None,
-     )
- 
-     device = BTHomeBluetoothDeviceData()
-diff --git a/tests/test_parser_v2.py b/tests/test_parser_v2.py
-index 8fee31a..3ff8bc3 100644
---- a/tests/test_parser_v2.py
-+++ b/tests/test_parser_v2.py
-@@ -97,6 +97,7 @@ def bytes_to_service_info(
-         advertisement=None,
-         connectable=False,
-         time=time,
-+        tx_power=None,
-     )
- 
- 
-@@ -3171,6 +3172,7 @@ def test_bthome_multiple_uuids(caplog):
-         advertisement=None,
-         connectable=False,
-         time=ADVERTISEMENT_TIME,
-+        tx_power=None,
-     )
- 
-     device = BTHomeBluetoothDeviceData()
