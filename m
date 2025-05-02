From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pytyhon3Packages.essentials-openapi: fix tests on sandboxed darwin
Date: Fri, 02 May 2025 03:55:56 +0000
Message-ID: <403529.patch.b20d91a4898e@nixpkgs.nixlore.dev>
In-Reply-To: <403529@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529/commits/b20d91a4898e7b5ab38fe546a88b098dbc0ec735
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/essentials-openapi/default.nix         | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
index cc31f97a17bb..450aedcca5b2 100644
--- a/pkgs/development/python-modules/essentials-openapi/default.nix
+++ b/pkgs/development/python-modules/essentials-openapi/default.nix
@@ -14,6 +14,7 @@
   pyyaml,
   rich,
   setuptools,
+  stdenv,
 }:
 buildPythonPackage rec {
   pname = "essentials-openapi";
@@ -59,6 +60,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "openapidocs" ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # These tests start a server using a hardcoded port, and since
+    # multiple Python versions are always built simultaneously, this
+    # failure is quite likely to occur.
+    "tests/test_cli.py"
+  ];
+
   meta = {
     homepage = "https://github.com/Neoteroi/essentials-openapi";
     description = "Functions to handle OpenAPI Documentation";
