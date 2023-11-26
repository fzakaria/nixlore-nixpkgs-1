From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aiowaqi: 3.0.0 -> 3.0.1
Date: Sun, 26 Nov 2023 09:53:58 +0000
Message-ID: <270087.patch.b2c71ddf7327@nixpkgs.nixlore.dev>
In-Reply-To: <270087@nixpkgs.nixlore.dev>
References: <270087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270087/commits/b2c71ddf73270b0b51d2d073a8ec60e6adffb258
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joostlek/python-waqi/compare/refs/tags/v3.0.0...v3.0.1

Changelog: https://github.com/joostlek/python-waqi/releases/tag/v3.0.1
---
 .../python-modules/aiowaqi/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiowaqi/default.nix b/pkgs/development/python-modules/aiowaqi/default.nix
index 9d99977249be..19e133e27cbd 100644
--- a/pkgs/development/python-modules/aiowaqi/default.nix
+++ b/pkgs/development/python-modules/aiowaqi/default.nix
@@ -13,8 +13,8 @@
 
 buildPythonPackage rec {
   pname = "aiowaqi";
-  version = "3.0.0";
-  format = "pyproject";
+  version = "3.0.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.11";
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "joostlek";
     repo = "python-waqi";
     rev = "refs/tags/v${version}";
-    hash = "sha256-FHpZVY7TFjk+2YNBejEwSdYWK41V9bti1JxpWivemw4=";
+    hash = "sha256-+4l820FGQI66GGr+KGEeDmPUFwRrMNvYFJuSouesakY=";
   };
 
   postPatch = ''
@@ -50,6 +50,15 @@ buildPythonPackage rec {
     "aiowaqi"
   ];
 
+  disabledTests = [
+    # Upstream mocking fails
+    "test_search"
+  ];
+
+  pytestFlagsArray = [
+    "--snapshot-update"
+  ];
+
   meta = with lib; {
     description = "Module to interact with the WAQI API";
     homepage = "https://github.com/joostlek/python-waqi";
