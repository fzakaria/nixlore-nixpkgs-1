From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.subarulink: refactor
Date: Mon, 06 Jan 2025 12:52:25 +0000
Message-ID: <371429.patch.dd7d2c203af5@nixpkgs.nixlore.dev>
In-Reply-To: <371429@nixpkgs.nixlore.dev>
References: <371429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371429/commits/dd7d2c203af5a1676ecd5bc7d4556360a6922073
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/subarulink/default.nix           | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
index c0c4fd0c244f..47918d96bbbb 100644
--- a/pkgs/development/python-modules/subarulink/default.nix
+++ b/pkgs/development/python-modules/subarulink/default.nix
@@ -7,24 +7,27 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   stdiomask,
 }:
 
 buildPythonPackage rec {
   pname = "subarulink";
   version = "0.7.13";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "G-Two";
-    repo = pname;
+    repo = "subarulink";
     tag = "v${version}";
     hash = "sha256-R6d9BaQDFSobiIsbI1I/eUaJt0VUU2ELdWU9xDyhuFc=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     stdiomask
   ];
@@ -50,10 +53,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python module for interacting with STARLINK-enabled vehicle";
-    mainProgram = "subarulink";
     homepage = "https://github.com/G-Two/subarulink";
     changelog = "https://github.com/G-Two/subarulink/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "subarulink";
   };
 }
