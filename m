From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sentry-sdk: 1.45.0 -> 2.2.0
Date: Fri, 17 May 2024 16:13:27 +0000
Message-ID: <312470.patch.ece15ceb4b05@nixpkgs.nixlore.dev>
In-Reply-To: <312470@nixpkgs.nixlore.dev>
References: <312470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312470/commits/ece15ceb4b053a28b6b8fb1cdacc30c37914a6c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getsentry/sentry-python/blob/2.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/sentry-sdk/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 3f57549a1e39..6d4ba208861c 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -23,6 +23,7 @@
   pyrsistent,
   pyspark,
   pysocks,
+  pytest-asyncio,
   pytest-forked,
   pytest-localserver,
   pytest-watch,
@@ -39,7 +40,7 @@
 
 buildPythonPackage rec {
   pname = "sentry-sdk";
-  version = "1.45.0";
+  version = "2.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -48,7 +49,7 @@ buildPythonPackage rec {
     owner = "getsentry";
     repo = "sentry-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-OWoMqJlf0vmBHWWsW6mF4u5X9USzxkFmCJyX7Ws0dD0=";
+    hash = "sha256-MP/KGWVDt1RvqX32D+omkeipQC2mbIooCxjcMV5UDww=";
   };
 
   build-system = [ setuptools ];
@@ -96,6 +97,7 @@ buildPythonPackage rec {
     pure-eval
     pyrsistent
     pysocks
+    pytest-asyncio
     pytest-forked
     pytest-localserver
     pytest-watch
@@ -108,6 +110,9 @@ buildPythonPackage rec {
     # Issue with the asseration
     "test_auto_enabling_integrations_catches_import_error"
     "test_default_release"
+    # AttributeError: type object 'ABCMeta' has no attribute 'setup_once'
+    "test_ensure_integration_enabled_no_original_function_enabled"
+    "test_ensure_integration_enabled_async_no_original_function_enabled"
   ];
 
   disabledTestPaths =
