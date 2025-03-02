From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/61] python313Packages.bleak-retry-connector: 3.8.1 -> 3.9.0
Date: Sun, 02 Mar 2025 20:03:35 +0000
Message-ID: <386461.patch.a52e0f507cd3@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/a52e0f507cd3016c400d5e6ff4bc97e6577518e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bleak-retry-connector/compare/refs/tags/v3.8.1...v3.9.0

Changelog: https://github.com/bluetooth-devices/bleak-retry-connector/blob/v3.9.0/CHANGELOG.md
---
 .../bleak-retry-connector/default.nix            | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index aecce4c13171..9d18f221997c 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  async-timeout,
   bleak,
   bluetooth-adapters,
   dbus-fast,
@@ -8,29 +7,25 @@
   fetchFromGitHub,
   poetry-core,
   pytestCheckHook,
-  pythonOlder,
   pytest-asyncio,
   pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
   pname = "bleak-retry-connector";
-  version = "3.8.1";
+  version = "3.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bleak-retry-connector";
     tag = "v${version}";
-    hash = "sha256-Vkmn+CKQm+i+MRx12U6AmDGUyhtagoXbpeC/uou311o=";
+    hash = "sha256-weZ44YhbCoDRByzta/tkl1maEuxewS+53jxFRDHK6so=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
-    async-timeout
     bleak
     bluetooth-adapters
     dbus-fast
@@ -42,13 +37,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # broken mocking
-    "test_establish_connection_can_cache_services_services_missing"
-    "test_establish_connection_with_dangerous_use_cached_services"
-    "test_establish_connection_without_dangerous_use_cached_services"
-  ];
-
   pythonImportsCheck = [ "bleak_retry_connector" ];
 
   meta = with lib; {
