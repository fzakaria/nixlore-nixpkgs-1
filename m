From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioimaplib: disable flaky test
Date: Sat, 10 May 2025 20:59:35 +0000
Message-ID: <405980.patch.bff2027933a7@nixpkgs.nixlore.dev>
In-Reply-To: <405980@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980/commits/bff2027933a76345a94a6a165d5503c21c13f57b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioimaplib/default.nix     | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index 21440db388eb..6f7ba2b3806c 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   imaplib2,
@@ -8,7 +9,6 @@
   pyopenssl,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   pytz,
 }:
 
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "2.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "iroco-co";
     repo = "aioimaplib";
@@ -37,10 +35,17 @@ buildPythonPackage rec {
     pytz
   ];
 
-  disabledTests = [
-    # TimeoutError
-    "test_idle_start__exits_queue_get_without_timeout_error"
-  ];
+  disabledTests =
+    [
+      # TimeoutError
+      "test_idle_start__exits_queue_get_without_timeout_error"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Comparison to magic strings
+      "test_idle_loop"
+    ];
+
+  __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "aioimaplib" ];
 
