From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/45] python3Packages.onvif-zeep-async: 3.2.5 -> 4.0.1
Date: Thu, 03 Jul 2025 17:46:09 +0000
Message-ID: <422162.patch.a4b762a3068b@nixpkgs.nixlore.dev>
In-Reply-To: <422162@nixpkgs.nixlore.dev>
References: <422162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422162/commits/a4b762a3068bf578d0a2a42dad9efb647d941496
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvideolibs/python-onvif-zeep-async/releases/tag/v4.0.0
https://github.com/openvideolibs/python-onvif-zeep-async/releases/tag/v4.0.1
---
 .../python-modules/onvif-zeep-async/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-zeep-async/default.nix b/pkgs/development/python-modules/onvif-zeep-async/default.nix
index 22fbbbdbd725..a09449f2002b 100644
--- a/pkgs/development/python-modules/onvif-zeep-async/default.nix
+++ b/pkgs/development/python-modules/onvif-zeep-async/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   ciso8601,
   fetchFromGitHub,
-  httpx,
   pythonOlder,
   setuptools,
   yarl,
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "onvif-zeep-async";
-  version = "3.2.5";
+  version = "4.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,14 +21,14 @@ buildPythonPackage rec {
     owner = "openvideolibs";
     repo = "python-onvif-zeep-async";
     tag = "v${version}";
-    hash = "sha256-tEJTVdFQXr2nz0DkuIUjNDSSZUdD457SMrNAUqqsiH8=";
+    hash = "sha256-adEU/SAJac1sOCZS0xb64T41Eak7/uxh6aq2xKUgjZ4=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     ciso8601
-    httpx
     yarl
     zeep
   ] ++ zeep.optional-dependencies.async;
