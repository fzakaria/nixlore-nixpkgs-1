From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.bitstruct: run tests
Date: Fri, 16 May 2025 02:38:26 +0000
Message-ID: <407511.patch.8dd2447a5e4f@nixpkgs.nixlore.dev>
In-Reply-To: <407511@nixpkgs.nixlore.dev>
References: <407511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407511/commits/8dd2447a5e4f9f03eac6c7a155d17359489c6af3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitstruct/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/bitstruct/default.nix b/pkgs/development/python-modules/bitstruct/default.nix
index 18a86126d8ef..6a75c9c9acb2 100644
--- a/pkgs/development/python-modules/bitstruct/default.nix
+++ b/pkgs/development/python-modules/bitstruct/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -21,6 +22,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bitstruct" ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   meta = with lib; {
     description = "Python bit pack/unpack package";
     homepage = "https://github.com/eerimoq/bitstruct";
