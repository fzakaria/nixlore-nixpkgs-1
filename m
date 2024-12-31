From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.onvif-zeep-async: 3.1.12 -> 3.1.13
Date: Tue, 31 Dec 2024 11:53:09 +0000
Message-ID: <369644.patch.28243f67679f@nixpkgs.nixlore.dev>
In-Reply-To: <369644@nixpkgs.nixlore.dev>
References: <369644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369644/commits/28243f67679f0e39d6d293b6b118ac2b1f8d775a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvideolibs/python-onvif-zeep-async/compare/refs/tags/v3.1.12...v3.1.13

Changelog: https://github.com/openvideolibs/python-onvif-zeep-async/releases/tag/v3.1.13
---
 .../onvif-zeep-async/default.nix              | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-zeep-async/default.nix b/pkgs/development/python-modules/onvif-zeep-async/default.nix
index 8da15eabe811..58f02971c949 100644
--- a/pkgs/development/python-modules/onvif-zeep-async/default.nix
+++ b/pkgs/development/python-modules/onvif-zeep-async/default.nix
@@ -2,25 +2,30 @@
   lib,
   buildPythonPackage,
   ciso8601,
-  fetchPypi,
+  fetchFromGitHub,
   httpx,
   pythonOlder,
+  setuptools,
   zeep,
 }:
 
 buildPythonPackage rec {
   pname = "onvif-zeep-async";
-  version = "3.1.12";
-  format = "setuptools";
+  version = "3.1.13";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-TXSwrWnDXzntXZN/u09QB3BsIa6tpf6LpGFKEyA/GH8=";
+  src = fetchFromGitHub {
+    owner = "openvideolibs";
+    repo = "python-onvif-zeep-async";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Z9LtKcgyebmdrChRz0QwiQdnrtcIVeCtKQAvL9gBMY4=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     ciso8601
     httpx
     zeep
@@ -33,9 +38,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "ONVIF Client Implementation in Python";
-    mainProgram = "onvif-cli";
     homepage = "https://github.com/hunterjm/python-onvif-zeep-async";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/openvideolibs/python-onvif-zeep-async/releases/tag/v${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "onvif-cli";
   };
 }
