From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mercadopago: fix build
Date: Fri, 15 Nov 2024 22:52:22 +0000
Message-ID: <356303.patch.d23a829310f1@nixpkgs.nixlore.dev>
In-Reply-To: <356303@nixpkgs.nixlore.dev>
References: <356303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356303/commits/d23a829310f17c93d879f139a7a3dd31f9c050e4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d271656f5b9d9b98080c1b0f77654de332fb858)
---
 .../python-modules/mercadopago/default.nix      | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mercadopago/default.nix b/pkgs/development/python-modules/mercadopago/default.nix
index 4f5ba6fe2c44..930c067086a3 100644
--- a/pkgs/development/python-modules/mercadopago/default.nix
+++ b/pkgs/development/python-modules/mercadopago/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   pythonOlder,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "mercadopago";
   version = "2.2.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,18 +21,24 @@ buildPythonPackage rec {
     hash = "sha256-u4/e/shfTyrucf+uj5nqAkeugX9JZjXBrNtoOkpff8c=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+  ];
 
   # require internet
   doCheck = false;
 
   pythonImportsCheck = [ "mercadopago" ];
 
-  meta = with lib; {
+  meta = {
     description = "This library provides developers with a simple set of bindings to help you integrate Mercado Pago API to a website and start receiving payments";
     homepage = "https://www.mercadopago.com";
     changelog = "https://github.com/mercadopago/sdk-python/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ derdennisop ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ derdennisop ];
   };
 }
