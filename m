From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] python312Packages.sensirion-ble: enable tests
Date: Sun, 15 Dec 2024 11:13:00 +0000
Message-ID: <365338.patch.dbf39d72a92a@nixpkgs.nixlore.dev>
In-Reply-To: <365338@nixpkgs.nixlore.dev>
References: <365338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365338/commits/dbf39d72a92af8809f7b2db8338ab068b0845396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sensirion-ble/default.nix   | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/sensirion-ble/default.nix b/pkgs/development/python-modules/sensirion-ble/default.nix
index 460d9bd2b1ad..17e583d6b0f0 100644
--- a/pkgs/development/python-modules/sensirion-ble/default.nix
+++ b/pkgs/development/python-modules/sensirion-ble/default.nix
@@ -1,13 +1,15 @@
 {
   lib,
+  bluetooth-data-tools,
+  bluetooth-sensor-state-data,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  bluetooth-data-tools,
-  bluetooth-sensor-state-data,
   home-assistant-bluetooth,
-  sensor-state-data,
+  pytest-cov-stub,
+  pytestCheckHook,
   pythonOlder,
+  sensor-state-data,
 }:
 
 buildPythonPackage rec {
@@ -24,11 +26,6 @@ buildPythonPackage rec {
     hash = "sha256-VeUfrQ/1Hqs9yueUKcv/ZpCDEEy84VDcZpuTT4fXSGw=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace " --cov=sensirion_ble --cov-report=term-missing:skip-covered" ""
-  '';
-
   build-system = [ hatchling ];
 
   dependencies = [
@@ -38,6 +35,11 @@ buildPythonPackage rec {
     sensor-state-data
   ];
 
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "sensirion_ble" ];
 
   meta = with lib; {
