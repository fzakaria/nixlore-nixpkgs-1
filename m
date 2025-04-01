From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deltalake: 0.20.1 -> 0.25.5
Date: Tue, 01 Apr 2025 13:09:26 +0000
Message-ID: <395174.patch.89d00af6f745@nixpkgs.nixlore.dev>
In-Reply-To: <395174@nixpkgs.nixlore.dev>
References: <395174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395174/commits/89d00af6f745e1a87a8bc0e7af2fd0373f5287b7
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deltalake/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index c072a5c82098..523c62ad9168 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -15,22 +15,23 @@
   pytest-cov,
   pytest-mock,
   pandas,
+  polars,
   azure-storage-blob,
 }:
 
 buildPythonPackage rec {
   pname = "deltalake";
-  version = "0.20.1";
+  version = "0.25.5";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-serMb6Rirmw+QLpET3NT2djBoFBW/TGu1/5qYjiYpKE=";
+    hash = "sha256-Fz5Lg/z/EPJkdK4RcWHD8r3V9EwwwgRjwktri1IOdlY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-WGnjVYws8ZZMv0MvBrohozxQuyOImktaLxuvAIiH+U0=";
+    hash = "sha256-6SGVKJu01MzZxJv29PZKea+Z2YwAnvzbdDlnA4R6Az0=";
   };
 
   env.OPENSSL_NO_VENDOR = 1;
@@ -64,6 +65,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pandas
+    polars
     pytest-benchmark
     pytest-cov
     pytest-mock
