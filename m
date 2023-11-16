From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.aioresponses: update disabled
Date: Thu, 16 Nov 2023 08:02:28 +0000
Message-ID: <267838.patch.a4f5a8dc459b@nixpkgs.nixlore.dev>
In-Reply-To: <267838@nixpkgs.nixlore.dev>
References: <267838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267838/commits/a4f5a8dc459b351a5afb6c49bf04eb5f1722bd74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioresponses/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 3bdafbb792ea..0d00b697ec5c 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   version = "0.7.5";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -45,10 +45,10 @@ buildPythonPackage rec {
     "aioresponses"
   ];
 
-  meta = {
+  meta = with lib; {
     description = "A helper to mock/fake web requests in python aiohttp package";
     homepage = "https://github.com/pnuckowski/aioresponses";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ rvl ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ rvl ];
   };
 }
