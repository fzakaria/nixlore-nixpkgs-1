From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.openant: enable tests
Date: Tue, 17 Oct 2023 06:47:41 +0000
Message-ID: <261581.patch.d3201462f95b@nixpkgs.nixlore.dev>
In-Reply-To: <261581@nixpkgs.nixlore.dev>
References: <261581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261581/commits/d3201462f95b91fe2d4ec45f124e1748146d76b9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and add optional-dependencies
---
 .../python-modules/openant/default.nix        | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openant/default.nix b/pkgs/development/python-modules/openant/default.nix
index 7a2949264d3c..ed142826160b 100644
--- a/pkgs/development/python-modules/openant/default.nix
+++ b/pkgs/development/python-modules/openant/default.nix
@@ -1,8 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, pythonOlder
 , setuptools
 , pyusb
+, influxdb-client
+, pyserial
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -10,6 +14,8 @@ buildPythonPackage rec {
   version = "1.2.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "Tigge";
     repo = "openant";
@@ -28,11 +34,27 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pyusb ];
 
+  passthru.optional-dependencies = {
+    serial = [
+      pyserial
+    ];
+    influx = [
+      influxdb-client
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "openant"
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/Tigge/openant";
     description = "ANT and ANT-FS Python Library";
     license = licenses.mit;
-    platforms = platforms.unix;
   };
 
 }
