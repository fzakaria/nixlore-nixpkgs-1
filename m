From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.smart-open: 7.0.4 -> 7.1.0
Date: Sun, 19 Jan 2025 20:24:12 +0000
Message-ID: <375144.patch.d4b076290c94@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144/commits/d4b076290c948383eb9ba8bb5a7b38a194a76138
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/piskvorky/smart_open/releases/tag/v7.1.0
---
 .../python-modules/smart-open/default.nix     | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 2de499d3083a..5bce34054cc9 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch,
   azure-common,
   azure-core,
   azure-storage-blob,
@@ -22,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "smart-open";
-  version = "7.0.4";
+  version = "7.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -31,19 +30,9 @@ buildPythonPackage rec {
     owner = "RaRe-Technologies";
     repo = "smart_open";
     tag = "v${version}";
-    hash = "sha256-4HOTaF6AKXGlVCvSGKnnaH73aa4IO0aRxz03XQ4gSd8=";
+    hash = "sha256-ANbM0bKmkK25WCKxV7KHlPjzfTAY7dP67mmahRwtXI8=";
   };
 
-  patches = [
-    # https://github.com/RaRe-Technologies/smart_open/pull/822
-    # fix test_smart_open.py on python 3.12
-    (fetchpatch {
-      name = "fix-smart-open-test.patch";
-      url = "https://github.com/RaRe-Technologies/smart_open/commit/3d29564ca034a56d343c9d14b178aaa0ff4c937c.patch";
-      hash = "sha256-CrAeqaIMM8bctWiFnq9uamnIlkaslDyjaWL6k9wUjT8=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ wrapt ];
@@ -69,7 +58,7 @@ buildPythonPackage rec {
     pytestCheckHook
     responses
     pynacl
-  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pytestFlagsArray = [ "smart_open" ];
 
@@ -82,7 +71,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    changelog = "https://github.com/piskvorky/smart_open/releases/tag/v${version}";
+    changelog = "https://github.com/piskvorky/smart_open/releases/tag/${src.tag}";
     description = "Library for efficient streaming of very large file";
     homepage = "https://github.com/RaRe-Technologies/smart_open";
     license = licenses.mit;
