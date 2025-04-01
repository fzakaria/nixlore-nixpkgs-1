From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiomqtt: 2.3.0 -> 2.3.1
Date: Tue, 01 Apr 2025 20:51:21 +0000
Message-ID: <395285.patch.8c94060dc76a@nixpkgs.nixlore.dev>
In-Reply-To: <395285@nixpkgs.nixlore.dev>
References: <395285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395285/commits/8c94060dc76a82d39619ec99113ecc188eafa70c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sbtinstruments/aiomqtt/compare/refs/tags/v2.3.0...v2.3.1

Changelog: https://github.com/sbtinstruments/aiomqtt/blob/v2.3.1/CHANGELOG.md
---
 .../python-modules/aiomqtt/default.nix        | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/aiomqtt/default.nix b/pkgs/development/python-modules/aiomqtt/default.nix
index d0cab13d5ffc..62baf0521752 100644
--- a/pkgs/development/python-modules/aiomqtt/default.nix
+++ b/pkgs/development/python-modules/aiomqtt/default.nix
@@ -3,37 +3,29 @@
   anyio,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   paho-mqtt,
-  poetry-core,
-  poetry-dynamic-versioning,
   pytestCheckHook,
   pythonOlder,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "aiomqtt";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "sbtinstruments";
     repo = "aiomqtt";
     tag = "v${version}";
-    hash = "sha256-a0z4Tv0x25Qd/ZMxUZmtYqrwlD7MugfHdsx+TGfBCYY=";
+    hash = "sha256-1UTCcvzbuZJ3KpYsVxiaVn9MjjS1MYYduM4jASAOR3Y=";
   };
 
-  build-system = [
-    poetry-core
-    poetry-dynamic-versioning
-  ];
+  build-system = [ hatchling ];
 
-  dependencies = [
-    paho-mqtt
-    typing-extensions
-  ];
+  dependencies = [ paho-mqtt ];
 
   nativeCheckInputs = [
     anyio
@@ -48,7 +40,6 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    broken = lib.versionOlder paho-mqtt.version "2";
     description = "Idiomatic asyncio MQTT client, wrapped around paho-mqtt";
     homepage = "https://github.com/sbtinstruments/aiomqtt";
     changelog = "https://github.com/sbtinstruments/aiomqtt/blob/${src.tag}/CHANGELOG.md";
