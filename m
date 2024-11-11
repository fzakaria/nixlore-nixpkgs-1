From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tidalapi: 0.7.6 -> 0.8.1
Date: Mon, 11 Nov 2024 17:53:21 +0000
Message-ID: <355241.patch.18fa25743f95@nixpkgs.nixlore.dev>
In-Reply-To: <355241@nixpkgs.nixlore.dev>
References: <355241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355241/commits/18fa25743f958b706494312a64fd2c85d361305e
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tidalapi/default.nix            | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index dcd27bffb2bc..b76d5861ebd4 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -2,22 +2,22 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python-dateutil,
   poetry-core,
   requests,
+  python-dateutil,
+  typing-extensions,
   isodate,
   ratelimit,
-  typing-extensions,
   mpegdash,
 }:
 buildPythonPackage rec {
   pname = "tidalapi";
-  version = "0.7.6";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-X6U34T1sM4P+JFpOfcI7CmULcGZ4SCXwP2fFHKi1cWE=";
+    hash = "sha256-60jkJgBTNRMWH9n8mx7gbJeI2+HhEbuOkbmqlgOrOms=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -25,14 +25,12 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     requests
     python-dateutil
-    mpegdash
+    typing-extensions
     isodate
     ratelimit
-    typing-extensions
+    mpegdash
   ];
 
-  doCheck = false; # tests require internet access
-
   pythonImportsCheck = [ "tidalapi" ];
 
   meta = {
