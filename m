From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.openvino: add packaging dep
Date: Sun, 09 Feb 2025 05:58:55 +0000
Message-ID: <380543.patch.34a8ebe493dc@nixpkgs.nixlore.dev>
In-Reply-To: <380543@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543/commits/34a8ebe493dc0cb2a76464b9628b825e498a517d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and remove deprecated openvino.runtime import
---
 pkgs/development/python-modules/openvino/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openvino/default.nix b/pkgs/development/python-modules/openvino/default.nix
index 474250114af8..b691b3a3958b 100644
--- a/pkgs/development/python-modules/openvino/default.nix
+++ b/pkgs/development/python-modules/openvino/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   openvino-native,
   numpy,
+  packaging,
 }:
 
 buildPythonPackage {
@@ -12,7 +13,10 @@ buildPythonPackage {
 
   src = openvino-native.python;
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [
+    numpy
+    packaging
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -23,10 +27,7 @@ buildPythonPackage {
     runHook postInstall
   '';
 
-  pythonImportsCheck = [
-    "openvino"
-    "openvino.runtime"
-  ];
+  pythonImportsCheck = [ "openvino" ];
 
   meta = with lib; {
     description = "OpenVINO(TM) Runtime";
