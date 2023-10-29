From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.cachier: refactor to pytestCheckXfailHook
Date: Sun, 29 Oct 2023 14:21:56 +0000
Message-ID: <264175.patch.79396eb1b6ba@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/79396eb1b6bafca3762a0c28d0908ff60b460a5c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cachier/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
index 2a1fe461d51c..5ac01ee5723d 100644
--- a/pkgs/development/python-modules/cachier/default.nix
+++ b/pkgs/development/python-modules/cachier/default.nix
@@ -7,7 +7,7 @@
 , watchdog
 , portalocker
 , pathtools
-, pytestCheckHook
+, pytestCheckXfailHook
 , pymongo
 , dnspython
 , pymongo-inmemory
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytestCheckXfailHook
     pymongo
     dnspython
     pymongo-inmemory
@@ -55,16 +55,6 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # touches network
-    "test_mongetter_default_param"
-    "test_stale_after_applies_dynamically"
-    "test_next_time_applies_dynamically"
-    "test_wait_for_calc_"
-    "test_precache_value"
-    "test_ignore_self_in_methods"
-    "test_mongo_index_creation"
-    "test_mongo_core"
-
     # don't test formatting
     "test_flake8"
   ];
