From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.msal-extensions: 1.2.0 -> 1.3.1
Date: Sun, 23 Mar 2025 13:38:54 +0000
Message-ID: <392382.patch.b699369c33e8@nixpkgs.nixlore.dev>
In-Reply-To: <392382@nixpkgs.nixlore.dev>
References: <392382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392382/commits/b699369c33e80c4650d97e57236872756fc5a011
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AzureAD/microsoft-authentication-extensions-for-python/releases/tag/1.3.1
---
 .../python-modules/msal-extensions/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/msal-extensions/default.nix b/pkgs/development/python-modules/msal-extensions/default.nix
index 5ee21cb824a9..16df12a6fcbe 100644
--- a/pkgs/development/python-modules/msal-extensions/default.nix
+++ b/pkgs/development/python-modules/msal-extensions/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "msal-extensions";
-  version = "1.2.0";
+  version = "1.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,13 +21,13 @@ buildPythonPackage rec {
     owner = "AzureAD";
     repo = "microsoft-authentication-extensions-for-python";
     tag = version;
-    hash = "sha256-javYE1XDW1yrMZ/BLqIu/pUXChlBZlACctbD2RfWuis=";
+    hash = "sha256-LRopszB8+8N9EajSmZvz0MTomp/qWZ5O3q00AHimZbY=";
   };
 
-  build-system = [ setuptools ];
-
   pythonRelaxDeps = [ "portalocker" ];
 
+  build-system = [ setuptools ];
+
   dependencies = [
     msal
     portalocker
@@ -41,6 +41,8 @@ buildPythonPackage rec {
       "test_token_cache_roundtrip_with_persistence_builder"
       "test_libsecret_persistence"
       "test_nonexistent_libsecret_persistence"
+      # Test requires network access
+      "test_token_cache_roundtrip_with_file_persistence"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       #  msal_extensions.osx.KeychainError
