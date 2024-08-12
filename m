From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python312Packages.openhomedevice: 2.3 -> 2.3.1
Date: Mon, 12 Aug 2024 21:35:59 +0000
Message-ID: <334241.patch.304da313a676@nixpkgs.nixlore.dev>
In-Reply-To: <334241@nixpkgs.nixlore.dev>
References: <334241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334241/commits/304da313a6762db4c3d9fc75e876a71051ff5040
X-GitHub-Login: iplusplus42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bazwilliams/openhomedevice/releases/tag/2.3.1
---
 .../python-modules/openhomedevice/default.nix          | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index eba21e895985..b5f60e565262 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "openhomedevice";
-  version = "2.3";
+  version = "2.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "bazwilliams";
     repo = "openhomedevice";
     rev = "refs/tags/${version}";
-    hash = "sha256-q8UG+PYtJ7lLlnw2Rt5O/SxOrUtYmwO1cEG1WocaQ7M=";
+    hash = "sha256-u05aciRFCnqMJRClUMApAPDLpXOKn4wUTLgvR7BVZTA=";
   };
 
   build-system = [ setuptools ];
@@ -36,12 +36,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # https://github.com/bazwilliams/openhomedevice/issues/23
-    "test_two"
-    "test_three"
-  ];
-
   pythonImportsCheck = [ "openhomedevice" ];
 
   pytestFlagsArray = [ "tests/*.py" ];
