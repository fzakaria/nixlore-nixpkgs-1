From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vallox-websocket-api: modernize
Date: Tue, 11 Mar 2025 17:10:10 +0000
Message-ID: <389022.patch.1fb908b932bc@nixpkgs.nixlore.dev>
In-Reply-To: <389022@nixpkgs.nixlore.dev>
References: <389022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389022/commits/1fb908b932bcbee9e1484248b887e009643dc90f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vallox-websocket-api/default.nix      | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/vallox-websocket-api/default.nix b/pkgs/development/python-modules/vallox-websocket-api/default.nix
index 8338ca463eeb..82f2110a9042 100644
--- a/pkgs/development/python-modules/vallox-websocket-api/default.nix
+++ b/pkgs/development/python-modules/vallox-websocket-api/default.nix
@@ -2,7 +2,6 @@
   lib,
   aiohttp,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   construct,
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "5.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "yozik04";
     repo = "vallox_websocket_api";
@@ -25,13 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-L9duL8XfDUxHgJxVbG7PPPRJRzVEckxqbB+1vX0GalU=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  pythonRelaxDeps = [ "websockets" ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     construct
     websockets
