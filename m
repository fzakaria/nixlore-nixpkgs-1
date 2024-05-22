From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.websocket-client: 1.7.0 -> 1.8.0
Date: Wed, 22 May 2024 22:02:53 +0000
Message-ID: <313802.patch.fee85e9f5c13@nixpkgs.nixlore.dev>
In-Reply-To: <313802@nixpkgs.nixlore.dev>
References: <313802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313802/commits/fee85e9f5c133d65991b6a2ba8598db83fdb1893
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/websocket-client/websocket-client/compare/refs/tags/v1.7.0...v1.8.0

Changelog: https://github.com/websocket-client/websocket-client/blob/v1.8.0/ChangeLog
---
 .../websocket-client/default.nix              | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
index 701583ad521d..0c58849771f4 100644
--- a/pkgs/development/python-modules/websocket-client/default.nix
+++ b/pkgs/development/python-modules/websocket-client/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
   python-socks,
   pythonOlder,
@@ -10,14 +10,16 @@
 
 buildPythonPackage rec {
   pname = "websocket-client";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-EOUR6jqMdEYx07135h6xftCTBMQTrULPbd+kx3h+j+Y=";
+  src = fetchFromGitHub {
+    owner = "websocket-client";
+    repo = "websocket-client";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rjhRZAzWbqzhyHIprHv/8thkdkBXax2dLXYoq3PyXlI=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -28,12 +30,17 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "websocket" ];
 
+  disabledTestPaths = [
+    # ConnectionRefusedError: [Errno 111] Connection refused
+    "compliance/test_fuzzingclient.py"
+  ];
+
   meta = with lib; {
     description = "Websocket client for Python";
-    mainProgram = "wsdump";
     homepage = "https://github.com/websocket-client/websocket-client";
     changelog = "https://github.com/websocket-client/websocket-client/blob/v${version}/ChangeLog";
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "wsdump";
   };
 }
