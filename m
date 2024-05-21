From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.nanoleaf: format with nixfmt
Date: Tue, 21 May 2024 20:55:22 +0000
Message-ID: <313486.patch.964fb46db077@nixpkgs.nixlore.dev>
In-Reply-To: <313486@nixpkgs.nixlore.dev>
References: <313486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313486/commits/964fb46db07774bea4fd0a7ef690aa135b55cd17
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanoleaf/default.nix       | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/nanoleaf/default.nix b/pkgs/development/python-modules/nanoleaf/default.nix
index 86ac6ba900f7..995c56510d65 100644
--- a/pkgs/development/python-modules/nanoleaf/default.nix
+++ b/pkgs/development/python-modules/nanoleaf/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-, requests
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -24,20 +25,14 @@ buildPythonPackage rec {
       --replace-fail 'gitVersion' '"${version}"'
   '';
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [
-    requests
-  ];
+  dependencies = [ requests ];
 
   # Module has no test
   doCheck = false;
 
-  pythonImportsCheck = [
-    "nanoleaf"
-  ];
+  pythonImportsCheck = [ "nanoleaf" ];
 
   meta = with lib; {
     description = "Module for interacting with Nanoleaf Aurora lighting";
