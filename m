From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python313Packages.websockets: 14.1 -> 15.0
Date: Tue, 04 Mar 2025 01:46:11 +0000
Message-ID: <386892.patch.7f830f27aa03@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/7f830f27aa03bccf0737659bd589249752744625
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aaugustin/websockets/blob/15.0/docs/project/changelog.rst
---
 pkgs/development/python-modules/websockets/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index 89e705b4fcad..711f3fdec697 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -7,11 +7,12 @@
   pythonAtLeast,
   pythonOlder,
   setuptools,
+  werkzeug,
 }:
 
 buildPythonPackage rec {
   pname = "websockets";
-  version = "14.1";
+  version = "15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +21,7 @@ buildPythonPackage rec {
     owner = "aaugustin";
     repo = "websockets";
     tag = version;
-    hash = "sha256-lH4BPP8AjR13rnl4m7IP52iSGHjKE4q1AmHv4t+PRXw=";
+    hash = "sha256-PlR2a0KNycdq/FhUX0qpthrrRckuE61FYV4uqHOMsY0=";
   };
 
   build-system = [ setuptools ];
@@ -46,7 +47,10 @@ buildPythonPackage rec {
       "test_reject_invalid_server_certificate"
     ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [
+    unittestCheckHook
+    werkzeug
+  ];
 
   preCheck = ''
     # https://github.com/python-websockets/websockets/issues/1509
