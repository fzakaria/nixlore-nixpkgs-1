From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.uvcclient: 0.11.1 -> 0.12.1
Date: Sun, 11 Aug 2024 01:22:18 +0000
Message-ID: <333812.patch.eb7c95694708@nixpkgs.nixlore.dev>
In-Reply-To: <333812@nixpkgs.nixlore.dev>
References: <333812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333812/commits/eb7c956947080cbc4223ec6b26b40db9384fbc97
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kk7ds/uvcclient/compare/refs/tags/0.11.1...v0.12.1
https://github.com/uilibs/uvcclient/blob/v0.12.1/CHANGELOG.md
---
 .../python-modules/uvcclient/default.nix      | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/uvcclient/default.nix b/pkgs/development/python-modules/uvcclient/default.nix
index 42f89f8d02fa..707a464d7e4f 100644
--- a/pkgs/development/python-modules/uvcclient/default.nix
+++ b/pkgs/development/python-modules/uvcclient/default.nix
@@ -2,36 +2,36 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  poetry-core,
   mock,
+  pytest-cov-stub,
+  pytest-xdist,
   pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "uvcclient";
-  version = "0.11.1";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-0OUdBygL2AAtccL5hdyL+0PIRK4o+lNN3droWDysDeI=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ilZTRoSuoJMWlyRfvY/PpTBbr+d6wx+T3cVyW3ZkXlY=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/test_camera.py \
-      --replace-fail "assertEquals" "assertEqual"
-  '';
-
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   nativeCheckInputs = [
     mock
+    pytest-cov-stub
+    pytest-xdist
     pytestCheckHook
   ];
 
   meta = with lib; {
+    changelog = "https://github.com/uilibs/uvcclient/blob/${src.rev}/CHANGELOG.md";
     description = "Client for Ubiquiti's Unifi Camera NVR";
     mainProgram = "uvc";
     homepage = "https://github.com/kk7ds/uvcclient";
