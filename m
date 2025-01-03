From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/55] python313Packages.aioautomower: 2024.10.3 -> 2024.12.0
Date: Fri, 03 Jan 2025 14:29:59 +0000
Message-ID: <370625.patch.2baaafa443e7@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/2baaafa443e7d86bc8250480d731d7598ff84cc6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Thomas55555/aioautomower/releases/tag/2024.12.0
---
 .../python-modules/aioautomower/default.nix           | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioautomower/default.nix b/pkgs/development/python-modules/aioautomower/default.nix
index 9c05c265f905..068a7c72ec05 100644
--- a/pkgs/development/python-modules/aioautomower/default.nix
+++ b/pkgs/development/python-modules/aioautomower/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   aiohttp,
+  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
@@ -18,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aioautomower";
-  version = "2024.10.3";
+  version = "2024.12.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -27,7 +28,7 @@ buildPythonPackage rec {
     owner = "Thomas55555";
     repo = "aioautomower";
     tag = version;
-    hash = "sha256-kLsHJBmNxh+PmJQ9Y9Ve/CACovzsRZyzVjor/VKUmYk=";
+    hash = "sha256-JLlmvd6Hgf1a3YU9xfbw8plEbRDNgCzxF3PpveGsrPg=";
   };
 
   postPatch = ''
@@ -47,6 +48,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    aioresponses
     freezegun
     pytest-asyncio
     pytest-cov-stub
@@ -56,13 +58,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aioautomower" ];
 
-  pytestFlagsArray = [ "--snapshot-update" ];
-
   disabledTests = [
     # File is missing
     "test_standard_mower"
     # Call no found
     "test_post_commands"
+    # Timezone mismatches
+    "test_full_planner_event"
+    "test_sinlge_planner_event"
   ];
 
   meta = with lib; {
