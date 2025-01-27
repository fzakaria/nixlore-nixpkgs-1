From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python313Packages.msal-extensions: fix build, enable tests
Date: Mon, 27 Jan 2025 09:03:45 +0000
Message-ID: <377253.patch.2d2b346eef19@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/2d2b346eef19ec10033f4033168e5081c9b43673
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/msal-extensions/default.nix      | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msal-extensions/default.nix b/pkgs/development/python-modules/msal-extensions/default.nix
index 2d996e77ffd2..cedd3f2a1c38 100644
--- a/pkgs/development/python-modules/msal-extensions/default.nix
+++ b/pkgs/development/python-modules/msal-extensions/default.nix
@@ -6,6 +6,7 @@
   portalocker,
   setuptools,
   pythonOlder,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -24,13 +25,21 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "portalocker" ];
+
   dependencies = [
     msal
     portalocker
   ];
 
-  # No tests found
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # `from gi.repository import Secret` fails to find libsecret
+    "test_token_cache_roundtrip_with_persistence_builder"
+    "test_libsecret_persistence"
+    "test_nonexistent_libsecret_persistence"
+  ];
 
   pythonImportsCheck = [ "msal_extensions" ];
 
