From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.av: 13.1.0 -> 14.1.0
Date: Sun, 09 Feb 2025 22:52:22 +0000
Message-ID: <380750.patch.a89d13129909@nixpkgs.nixlore.dev>
In-Reply-To: <380750@nixpkgs.nixlore.dev>
References: <380750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380750/commits/a89d1312990957d86d8b1e0798eb95e29af21b4b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyAV-Org/PyAV/compare/refs/tags/v13.1.0...v14.1.0

Changelog: https://github.com/PyAV-Org/PyAV/blob/v14.1.0/CHANGELOG.rst
---
 pkgs/development/python-modules/av/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index 3681904179e9..f123d3ccdd50 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "av";
-  version = "13.1.0";
+  version = "14.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "PyAV-Org";
     repo = "PyAV";
     tag = "v${version}";
-    hash = "sha256-x2a9SC4uRplC6p0cD7fZcepFpRidbr6JJEEOaGSWl60=";
+    hash = "sha256-GYdt6KMMmDSyby447MbShL2GbrH8R1UuOeiVlztGuS4=";
   };
 
   build-system = [
@@ -57,11 +57,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # av.error.InvalidDataError: [Errno 1094995529] Invalid data found when processing input: 'custom_io_output.mpd'
-    "test_writing_to_custom_io_dash"
-  ];
-
   # `__darwinAllowLocalNetworking` doesn’t work for these; not sure why.
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     "tests/test_timeout.py"
@@ -78,7 +73,6 @@ buildPythonPackage rec {
     "av.datasets"
     "av.descriptor"
     "av.dictionary"
-    "av.enum"
     "av.error"
     "av.filter"
     "av.format"
