From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.binance-connector: switch to pypa builder
Date: Mon, 13 Jan 2025 21:49:03 +0000
Message-ID: <373568.patch.6dceb2db13a5@nixpkgs.nixlore.dev>
In-Reply-To: <373568@nixpkgs.nixlore.dev>
References: <373568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373568/commits/6dceb2db13a5c33f7843383e2250805fcb152075
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/binance-connector/default.nix         | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/binance-connector/default.nix b/pkgs/development/python-modules/binance-connector/default.nix
index 3946cfdb2013..dfecac9e1faa 100644
--- a/pkgs/development/python-modules/binance-connector/default.nix
+++ b/pkgs/development/python-modules/binance-connector/default.nix
@@ -5,10 +5,10 @@
   pycryptodome,
   pythonOlder,
   requests,
+  setuptools,
   websocket-client,
   # dependencies for tests
   pytest-cov-stub,
-  pytest,
   sure,
   responses,
   pytestCheckHook,
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "binance-connector";
   version = "3.12.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -28,7 +28,9 @@ buildPythonPackage rec {
     hash = "sha256-8O73+fli0HNbvGBcyg79ZGOTQvL0TF5SCfogI6btlrA=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     pycryptodome
     websocket-client
@@ -36,7 +38,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-cov-stub
-    pytest
     sure
     responses
     pytestCheckHook
