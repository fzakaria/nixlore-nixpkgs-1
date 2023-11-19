From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.adafruit-nrfutil: 1 -> 0.5.3.post17
Date: Sun, 19 Nov 2023 19:42:57 +0000
Message-ID: <268564.patch.25b859ae0eaa@nixpkgs.nixlore.dev>
In-Reply-To: <268564@nixpkgs.nixlore.dev>
References: <268564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268564/commits/25b859ae0eaaf1b8a36a2511713ffae4ae511fb8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build and applies various updates:

https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post17
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post16
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post15
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post14
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post13
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/%24(APPVEYOR_REPO_TAG_NAME)
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post10
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post9
https://github.com/adafruit/Adafruit_nRF52_nrfutil/releases/tag/0.5.3.post8
---
 .../adafruit-nrfutil/default.nix              | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-nrfutil/default.nix b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
index 0197bf21927f..7c3aad0f2d92 100644
--- a/pkgs/development/python-modules/adafruit-nrfutil/default.nix
+++ b/pkgs/development/python-modules/adafruit-nrfutil/default.nix
@@ -1,43 +1,40 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, fetchpatch
-, pythonOlder
+
+# build-system
+, setuptools
+
+# dependencies
 , pyserial
 , click
 , ecdsa
+
+# tests
 , behave
 , nose
 }:
 
 buildPythonPackage rec {
   pname = "adafruit-nrfutil";
-  version = "1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "0.5.3.post17";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "Adafruit_nRF52_nrfutil";
-    rev = "refs/tags/appveyor-test-release-${version}";
-    hash = "sha256-wsspDg8XwEtJwJye6Z3TXaIN1TcfI7gYDah3L/xiiLo=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-mHHKOQE9AGBX8RAyaPOy+JS3fTs98+AFdq9qsVy7go4=";
   };
 
-  patches = [
-    # Pull a patch which fixes the tests, but is not yet released in a new version:
-    # https://github.com/adafruit/Adafruit_nRF52_nrfutil/pull/38
-    (fetchpatch {
-      name = "fix-tests.patch";
-      url = "https://github.com/adafruit/Adafruit_nRF52_nrfutil/commit/e5fbcc8ee5958041db38c04139ba686bf7d1b845.patch";
-      hash = "sha256-0tbJldGtYcDdUzA3wZRv0lenXVn6dqV016U9nMpQ6/w=";
-    })
+  nativeBuildInputs = [
+    setuptools
   ];
 
   propagatedBuildInputs = [
-    pyserial
     click
     ecdsa
+    pyserial
   ];
 
   nativeCheckInputs = [
