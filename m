From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python311Packages.ibm-watson: refactor
Date: Sun, 19 May 2024 23:32:52 +0000
Message-ID: <313006.patch.b4c5d536b697@nixpkgs.nixlore.dev>
In-Reply-To: <313006@nixpkgs.nixlore.dev>
References: <313006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313006/commits/b4c5d536b69730cb35e3b7186fb328a7213c7a93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibm-watson/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ibm-watson/default.nix b/pkgs/development/python-modules/ibm-watson/default.nix
index 7e04c4b7768a..238772361884 100644
--- a/pkgs/development/python-modules/ibm-watson/default.nix
+++ b/pkgs/development/python-modules/ibm-watson/default.nix
@@ -8,6 +8,7 @@
 , python-dotenv
 , pythonOlder
 , requests
+, setuptools
 , responses
 , websocket-client
 }:
@@ -15,7 +16,7 @@
 buildPythonPackage rec {
   pname = "ibm-watson";
   version = "8.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -26,7 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-r7A5i17KIy1pBrj01yeknfrOFjb5yZco8ZOc7tlFM7k=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     ibm-cloud-sdk-core
     python-dateutil
     requests
