From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.ptest: refactor
Date: Fri, 10 Jan 2025 14:41:12 +0000
Message-ID: <372669.patch.090e1d374229@nixpkgs.nixlore.dev>
In-Reply-To: <372669@nixpkgs.nixlore.dev>
References: <372669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372669/commits/090e1d3742297c9a92507251c8e05dbdbac4dec2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ptest/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ptest/default.nix b/pkgs/development/python-modules/ptest/default.nix
index d7de0c6ecb04..def86273b9dc 100644
--- a/pkgs/development/python-modules/ptest/default.nix
+++ b/pkgs/development/python-modules/ptest/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "ptest";
   version = "2.0.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KarlGong";
@@ -17,6 +18,13 @@ buildPythonPackage rec {
     hash = "sha256-lmiBqFWGfYdsBXCh6dQ9xed+HhpP6PWa9Csr68GtLxs=";
   };
 
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ptest" ];
+
+  # I don't know how to run the tests
+  doCheck = false;
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
@@ -24,9 +32,10 @@ buildPythonPackage rec {
     ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "Test classes and test cases using decorators, execute test cases by command line, and get clear reports";
     homepage = "https://pypi.python.org/pypi/ptest";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
+    mainProgram = "ptest";
   };
 }
