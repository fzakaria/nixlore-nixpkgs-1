From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] Revert "python3Packages.paho-mqtt: 1.6.1 -> 2.0.0"
Date: Tue, 12 Mar 2024 23:41:15 +0000
Message-ID: <295458.patch.8d83651baa70@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458/commits/8d83651baa70cfb22fbff366b25dc9d51b6aede1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ed27b070f7789065896da53e0e1e178d91593cb2.

Too early, many consumers are not ready for its breaking changes.
---
 .../python-modules/paho-mqtt/default.nix      | 35 ++++++-------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
index f5d658ddba25..8c0e54d18d60 100644
--- a/pkgs/development/python-modules/paho-mqtt/default.nix
+++ b/pkgs/development/python-modules/paho-mqtt/default.nix
@@ -2,43 +2,30 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, hatchling
-, pysocks
+, isPy3k
 , pytestCheckHook
+, mock
+, six
 }:
 
 buildPythonPackage rec {
   pname = "paho-mqtt";
-  version = "2.0.0";
-  pyproject = true;
+  version = "1.6.1";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "eclipse";
     repo = "paho.mqtt.python";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-dR/MCz3c9eHai76I17PGD71E5/nZVEo6uRwUULOzKQU=";
+    rev = "v${version}";
+    hash = "sha256-9nH6xROVpmI+iTKXfwv2Ar1PAmWbEunI3HO0pZyK6Rg=";
   };
 
-  build-system = [
-    hatchling
-  ];
-
-  optional-dependencies.proxy = [
-    pysocks
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
-  ]
-  ++ optional-dependencies.proxy;
-
-  preCheck = ''
-    #  Traceback (most recent call last):
-    #  File "/build/source/tests/lib/clients/01-asyncio.py", line 6, in <module>
-    #     from tests.paho_test import get_test_server_port
-    #  ModuleNotFoundError: No module named 'tests'
-    export PYTHONPATH=$(pwd):$PYTHONPATH
-  '';
+    six
+  ] ++ lib.optionals (!isPy3k) [
+    mock
+  ];
 
   doCheck = !stdenv.isDarwin;
 
