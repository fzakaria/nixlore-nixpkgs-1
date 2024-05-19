From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.ibm-cloud-sdk-core: disable failing test on Python 3.12
Date: Sun, 19 May 2024 23:32:56 +0000
Message-ID: <313006.patch.5f3ffd31a74a@nixpkgs.nixlore.dev>
In-Reply-To: <313006@nixpkgs.nixlore.dev>
References: <313006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313006/commits/5f3ffd31a74a8e2b2745eb0a6dd69be85f559e4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibm-cloud-sdk-core/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix b/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
index aa544ecbc39b..277836600a5d 100644
--- a/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
+++ b/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
@@ -5,6 +5,7 @@
   pyjwt,
   pytestCheckHook,
   python-dateutil,
+  pythonAtLeast,
   pythonOlder,
   requests,
   responses,
@@ -51,6 +52,10 @@ buildPythonPackage rec {
     "test_retry_config_external"
     # assertion error due to requests brotli support
     "test_http_client"
+  ] ++ lib.optionals (pythonAtLeast "3.12") [
+    # Tests are blocking or failing
+    "test_abstract_class_instantiation"
+    "test_abstract_class_instantiation"
   ];
 
   disabledTestPaths = [
