From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.bitstruct: modernize
Date: Mon, 24 Feb 2025 16:08:10 +0000
Message-ID: <384798.patch.f6920266f316@nixpkgs.nixlore.dev>
In-Reply-To: <384798@nixpkgs.nixlore.dev>
References: <384798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384798/commits/f6920266f31644f2c1be0f24f210360f4455123d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitstruct/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitstruct/default.nix b/pkgs/development/python-modules/bitstruct/default.nix
index 61977300408f..eea554734d9a 100644
--- a/pkgs/development/python-modules/bitstruct/default.nix
+++ b/pkgs/development/python-modules/bitstruct/default.nix
@@ -2,15 +2,20 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "bitstruct";
   version = "8.20.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  build-system = [
+    setuptools
+  ];
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
