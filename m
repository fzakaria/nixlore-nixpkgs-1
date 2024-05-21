From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.limits: 3.10.1 -> 3.12.0
Date: Tue, 21 May 2024 23:23:07 +0000
Message-ID: <313505.patch.59f2b793b003@nixpkgs.nixlore.dev>
In-Reply-To: <313505@nixpkgs.nixlore.dev>
References: <313505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313505/commits/59f2b793b003e69b514aa7a2c49cd01f4a96b85e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable tests on Python 3.12, as they currently crash somewhere in
protobuf on all supported platforms.

https://github.com/alisaifee/limits/releases/tag/3.11.0
https://github.com/alisaifee/limits/releases/tag/3.12.0
---
 pkgs/development/python-modules/limits/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index 9849541282f8..111c55145e5f 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "limits";
-  version = "3.10.1";
+  version = "3.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     postFetch = ''
       rm "$out/limits/_version.py"
     '';
-    hash = "sha256-Ax0P9rYTPOrhtOw7FLElSNTGQ3WWCboM3FodTOGZWu8=";
+    hash = "sha256-EH2/75tcKuS11XKuo4lCQrFe4/XJZpcWhuGlSuhIk18=";
   };
 
   postPatch = ''
@@ -93,12 +93,14 @@ buildPythonPackage rec {
     ];
   };
 
+  doCheck = pythonOlder "3.12"; # SystemError in protobuf
+
   nativeCheckInputs = [
     hiro
     pytest-asyncio
     pytest-lazy-fixture
     pytestCheckHook
-  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+  ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
 
   pythonImportsCheck = [
     "limits"
