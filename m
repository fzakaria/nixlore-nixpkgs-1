From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.msal-extensions: disable failing tests on darwin
Date: Sat, 08 Feb 2025 09:46:54 +0000
Message-ID: <380304.patch.7c30daaa70c0@nixpkgs.nixlore.dev>
In-Reply-To: <380304@nixpkgs.nixlore.dev>
References: <380304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380304/commits/7c30daaa70c03e826547e92034beb90d48de593d
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../msal-extensions/default.nix               | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/msal-extensions/default.nix b/pkgs/development/python-modules/msal-extensions/default.nix
index cedd3f2a1c38..5ee21cb824a9 100644
--- a/pkgs/development/python-modules/msal-extensions/default.nix
+++ b/pkgs/development/python-modules/msal-extensions/default.nix
@@ -5,6 +5,7 @@
   msal,
   portalocker,
   setuptools,
+  stdenv,
   pythonOlder,
   pytestCheckHook,
 }:
@@ -34,12 +35,18 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # `from gi.repository import Secret` fails to find libsecret
-    "test_token_cache_roundtrip_with_persistence_builder"
-    "test_libsecret_persistence"
-    "test_nonexistent_libsecret_persistence"
-  ];
+  disabledTests =
+    [
+      # `from gi.repository import Secret` fails to find libsecret
+      "test_token_cache_roundtrip_with_persistence_builder"
+      "test_libsecret_persistence"
+      "test_nonexistent_libsecret_persistence"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      #  msal_extensions.osx.KeychainError
+      "test_keychain_roundtrip"
+      "test_keychain_persistence"
+    ];
 
   pythonImportsCheck = [ "msal_extensions" ];
 
