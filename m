From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.meraki: modernize
Date: Wed, 08 Jan 2025 17:04:44 +0000
Message-ID: <372185.patch.5a8db71a0b80@nixpkgs.nixlore.dev>
In-Reply-To: <372185@nixpkgs.nixlore.dev>
References: <372185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372185/commits/5a8db71a0b801af99ff67a1072a706cc650dda41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meraki/default.nix         | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index 0162fa6145fc..6305681ab354 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -2,24 +2,31 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pythonOlder,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "meraki";
   version = "1.54.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-GjBFNp4dfP41D8MB+17p6KUVV8q+tMiN4WXVzP20A6w=";
+  src = fetchFromGitHub {
+    owner = "meraki";
+    repo = "dashboard-api-python";
+    tag = version;
+    hash = "sha256-eRGVC0M8PtK3UUuECXUXrD5rGnAK04f+3/xVl+2rjAM=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     aiohttp
     requests
   ];
@@ -29,11 +36,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "meraki" ];
 
-  meta = with lib; {
-    description = "Provides all current Meraki dashboard API calls to interface with the Cisco Meraki cloud-managed platform";
+  meta = {
+    description = "Cisco Meraki cloud-managed platform dashboard API python library";
     homepage = "https://github.com/meraki/dashboard-api-python";
     changelog = "https://github.com/meraki/dashboard-api-python/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dylanmtaylor ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dylanmtaylor ];
   };
 }
