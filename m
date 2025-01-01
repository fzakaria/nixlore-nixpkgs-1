From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.matrix-client: refactor
Date: Wed, 01 Jan 2025 02:48:45 +0000
Message-ID: <369839.patch.41728e065f81@nixpkgs.nixlore.dev>
In-Reply-To: <369839@nixpkgs.nixlore.dev>
References: <369839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369839/commits/41728e065f81581ccbf5007006a20809f3c9e307
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matrix-client/default.nix    | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/matrix-client/default.nix b/pkgs/development/python-modules/matrix-client/default.nix
index 034a1745b990..fa2445662c06 100644
--- a/pkgs/development/python-modules/matrix-client/default.nix
+++ b/pkgs/development/python-modules/matrix-client/default.nix
@@ -5,21 +5,26 @@
   pytestCheckHook,
   requests,
   responses,
+  setuptools,
   urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "matrix-client";
   version = "0.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "matrix_client";
     inherit version;
-    sha256 = "0mii7ib3bah5ppqs7i8sjv5l0zbl57011908m4l0jbyby90ayy06";
+    hash = "sha256-BnivQPLLLwkoqQikEMApdH1Ay5YaxaPxvQWqNVY8MVY=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "urllib3" ];
+
+  dependencies = [
     requests
     urllib3
   ];
@@ -36,10 +41,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "matrix_client" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python Matrix Client-Server SDK";
     homepage = "https://github.com/matrix-org/matrix-python-sdk";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ olejorgenb ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ olejorgenb ];
   };
 }
