From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python312Packages.tidalapi: 0.7.6 -> 0.8.3
Date: Tue, 31 Dec 2024 14:09:33 +0000
Message-ID: <369680.patch.41883de1adbd@nixpkgs.nixlore.dev>
In-Reply-To: <369680@nixpkgs.nixlore.dev>
References: <369680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369680/commits/41883de1adbd9e7c4afbffec9ddf02a63ebd1bd4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tamland/python-tidal/blob/v0.8.3/HISTORY.rst
---
 pkgs/development/python-modules/tidalapi/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index dcd27bffb2bc..956846ba82f1 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -12,17 +12,17 @@
 }:
 buildPythonPackage rec {
   pname = "tidalapi";
-  version = "0.7.6";
+  version = "0.8.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-X6U34T1sM4P+JFpOfcI7CmULcGZ4SCXwP2fFHKi1cWE=";
+    hash = "sha256-3I5Xi9vmyAlUNKBmmTuGnetaiiVzL3sEEy31npRZlFU=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     python-dateutil
     mpegdash
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "tidalapi" ];
 
   meta = {
-    changelog = "https://github.com/tamland/python-tidal/releases/tag/v${version}";
+    changelog = "https://github.com/tamland/python-tidal/blob/v${version}/HISTORY.rst";
     description = "Unofficial Python API for TIDAL music streaming service";
     homepage = "https://github.com/tamland/python-tidal";
     license = lib.licenses.gpl3;
