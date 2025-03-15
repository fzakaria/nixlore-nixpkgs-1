From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.surepy: refactor
Date: Sat, 15 Mar 2025 12:24:37 +0000
Message-ID: <390121.patch.16a8c896a231@nixpkgs.nixlore.dev>
In-Reply-To: <390121@nixpkgs.nixlore.dev>
References: <390121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390121/commits/16a8c896a23103aa9b33411c0927d7f6c13b9f32
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/surepy/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/surepy/default.nix b/pkgs/development/python-modules/surepy/default.nix
index 4a0ceeea17f2..154e80a938fd 100644
--- a/pkgs/development/python-modules/surepy/default.nix
+++ b/pkgs/development/python-modules/surepy/default.nix
@@ -20,13 +20,13 @@
 buildPythonPackage rec {
   pname = "surepy";
   version = "0.9.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "benleb";
-    repo = pname;
+    repo = "surepy";
     tag = "v${version}";
     hash = "sha256-ETgpXSUUsV1xoZjdnL2bzn4HwDjKC2t13yXwf28OBqI=";
   };
@@ -37,9 +37,9 @@ buildPythonPackage rec {
     "rich"
   ];
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiodns
     aiohttp
     async-timeout
@@ -60,9 +60,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python library to interact with the Sure Petcare API";
-    mainProgram = "surepy";
     homepage = "https://github.com/benleb/surepy";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/benleb/surepy/releases/tag/v${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "surepy";
   };
 }
