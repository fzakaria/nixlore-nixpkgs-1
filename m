From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.paho-mqtt: 1.6.1 -> 2.0.0
Date: Mon, 12 Feb 2024 06:21:58 +0000
Message-ID: <288219.patch.9176dfb9273e@nixpkgs.nixlore.dev>
In-Reply-To: <288219@nixpkgs.nixlore.dev>
References: <288219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288219/commits/9176dfb9273e96e55c233e2e1b829ba5840e8df4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eclipse/paho.mqtt.python/compare/v1.6.1...v2.0.0

Changelog: https://github.com/eclipse/paho.mqtt.python/blob/v2.0.0/ChangeLog.txt
---
 .../python-modules/paho-mqtt/default.nix      | 40 +++++++++++++------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
index 8c0e54d18d60..e93160c521f4 100644
--- a/pkgs/development/python-modules/paho-mqtt/default.nix
+++ b/pkgs/development/python-modules/paho-mqtt/default.nix
@@ -1,42 +1,58 @@
 { lib
 , stdenv
 , buildPythonPackage
+, pythonOlder
 , fetchFromGitHub
-, isPy3k
+, hatchling
 , pytestCheckHook
-, mock
-, six
 }:
 
-buildPythonPackage rec {
+let
+  testing = fetchFromGitHub {
+    owner = "eclipse";
+    repo = "paho.mqtt.testing";
+    rev = "9d7bb80bb8b9d9cfc0b52f8cb4c1916401281103";
+    hash = "sha256-3QqCLgV4WMZuG8+3nIa3g9PtzH7cXjw1fWbZkj7H3RU=";
+  };
+in buildPythonPackage rec {
   pname = "paho-mqtt";
-  version = "1.6.1";
-  format = "setuptools";
+  version = "2.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "eclipse";
     repo = "paho.mqtt.python";
     rev = "v${version}";
-    hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
+    hash = "sha256-dR/MCz3c9eHai76I17PGD71E5/nZVEo6uRwUULOzKQU=";
   };
 
+  build-system = [
+    hatchling
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
-    six
-  ] ++ lib.optionals (!isPy3k) [
-    mock
   ];
 
   doCheck = !stdenv.isDarwin;
 
+  preCheck = ''
+    ln -s ${testing} paho.mqtt.testing
+
+    export PYTHONPATH=".:$PYTHONPATH"
+  '';
+
   pythonImportsCheck = [
     "paho.mqtt"
   ];
 
   meta = with lib; {
-    description = "MQTT version 3.1.1 client class";
+    changelog = "https://github.com/eclipse/paho.mqtt.python/blob/${src.rev}/ChangeLog.txt";
+    description = "MQTT version 5.0/3.1.1 client class";
     homepage = "https://eclipse.org/paho";
-    license = licenses.epl10;
+    license = licenses.epl20;
     maintainers = with maintainers; [ mog dotlambda ];
   };
 }
