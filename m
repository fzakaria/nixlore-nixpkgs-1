From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dbus-fast: 2.24.3 -> 2.28.0
Date: Thu, 09 Jan 2025 20:15:05 +0000
Message-ID: <372470.patch.d8c5ac52b511@nixpkgs.nixlore.dev>
In-Reply-To: <372470@nixpkgs.nixlore.dev>
References: <372470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372470/commits/d8c5ac52b51119dc395cf37198bee9d6891fb7e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/dbus-fast/compare/refs/tags/v2.24.3...v2.28.0

Changelog: https://github.com/Bluetooth-Devices/dbus-fast/blob/v2.28.0/CHANGELOG.md
---
 pkgs/development/python-modules/dbus-fast/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index 54d102e4491e..8535ef35444c 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -8,6 +8,7 @@
   poetry-core,
   pytest,
   pytest-asyncio,
+  pytest-codspeed,
   pytest-cov-stub,
   python,
   pythonOlder,
@@ -16,16 +17,16 @@
 
 buildPythonPackage rec {
   pname = "dbus-fast";
-  version = "2.24.3";
+  version = "2.28.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "dbus-fast";
     tag = "v${version}";
-    hash = "sha256-RRVQCah44YTgRoGKtTDFU3dsaFbiUnKze3tZoCLM4uk=";
+    hash = "sha256-qASafZv4PvTQnb0hc3pBPUQgZ4vEjz77KcDeVbc04Tc=";
   };
 
   # The project can build both an optimized cython version and an unoptimized
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     dbus
     pytest
     pytest-asyncio
+    pytest-codspeed
     pytest-cov-stub
   ];
 
@@ -68,7 +70,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Faster version of dbus-next";
     homepage = "https://github.com/bluetooth-devices/dbus-fast";
-    changelog = "https://github.com/Bluetooth-Devices/dbus-fast/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/Bluetooth-Devices/dbus-fast/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
