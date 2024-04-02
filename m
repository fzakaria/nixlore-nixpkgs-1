From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.limits: fix build failure
Date: Tue, 02 Apr 2024 18:03:27 +0000
Message-ID: <301013.patch.10e33eb16279@nixpkgs.nixlore.dev>
In-Reply-To: <301013@nixpkgs.nixlore.dev>
References: <301013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301013/commits/10e33eb1627911919aa519847db6241b4b2edd2e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relax dependency for packaging

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/limits/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index 4fafc1180baf..2e543d81bba8 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -18,6 +18,7 @@
 , redis
 , setuptools
 , typing-extensions
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -54,6 +55,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     setuptools
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = [
@@ -100,6 +102,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
+  pythonRelaxDeps = [
+    "packaging"
+  ];
+
   pythonImportsCheck = [
     "limits"
   ];
