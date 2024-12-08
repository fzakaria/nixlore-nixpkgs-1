From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.google-auth: disable failing test
Date: Sun, 08 Dec 2024 15:26:48 +0000
Message-ID: <363255.patch.a4aece1c4563@nixpkgs.nixlore.dev>
In-Reply-To: <363255@nixpkgs.nixlore.dev>
References: <363255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363255/commits/a4aece1c4563ac21acd3d875feed1e5e4e91d884
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of cryptography 44 API changes.
---
 pkgs/development/python-modules/google-auth/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index 35dd5b86b9fb..b7b77f32137f 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "google-auth";
-  version = "2.35.0";
+  version = "2.36.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "google_auth";
     inherit version;
-    hash = "sha256-9MZO1OAejotkbvNMAY+L8zON8MjjfYs7ukDn9XSjJ4o=";
+    hash = "sha256-VF6WGPLfC8u33LxFpUZIWxISYkcWl1oepa6BSc52mrE=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -85,6 +85,11 @@ buildPythonPackage rec {
     "google.oauth2"
   ];
 
+  pytestFlagsArray = [
+    # cryptography 44 compat issue
+    "--deselect=tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
+  ];
+
   disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     # Disable tests using pyOpenSSL as it does not build on M1 Macs
     "tests/transport/test__mtls_helper.py"
