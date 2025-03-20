From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python312Packages.nethsm: refactor
Date: Thu, 20 Mar 2025 15:26:22 +0000
Message-ID: <391588.patch.938dea8eab92@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/938dea8eab92fb80ccf0b82418ac0f235b05cd6e
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nethsm/default.nix         | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/nethsm/default.nix b/pkgs/development/python-modules/nethsm/default.nix
index 5fabc4cf47e3..9adb0b7eb947 100644
--- a/pkgs/development/python-modules/nethsm/default.nix
+++ b/pkgs/development/python-modules/nethsm/default.nix
@@ -10,13 +10,9 @@
   urllib3,
 }:
 
-let
+buildPythonPackage rec {
   pname = "nethsm";
   version = "1.3.0";
-in
-
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
   src = fetchPypi {
@@ -24,7 +20,11 @@ buildPythonPackage {
     hash = "sha256-F0jSlT/xM8xaQWfUp87p+2RY/8hG7vRq8/VJ4a5Fkhw=";
   };
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = true;
+
+  build-system = [ flit-core ];
+
+  dependencies = [
     certifi
     cryptography
     python-dateutil
@@ -32,19 +32,13 @@ buildPythonPackage {
     urllib3
   ];
 
-  nativeBuildInputs = [
-    flit-core
-  ];
-
-  pythonRelaxDeps = true;
-
   pythonImportsCheck = [ "nethsm" ];
 
   meta = with lib; {
     description = "Client-side Python SDK for NetHSM";
     homepage = "https://github.com/Nitrokey/nethsm-sdk-py";
     changelog = "https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ frogamic ];
   };
 }
