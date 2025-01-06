From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aiosyncthing: refactor
Date: Mon, 06 Jan 2025 11:14:15 +0000
Message-ID: <371396.patch.f3fe1478712c@nixpkgs.nixlore.dev>
In-Reply-To: <371396@nixpkgs.nixlore.dev>
References: <371396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371396/commits/f3fe1478712c25d6729a21f9187112bad0575916
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- migrate build-system
---
 .../python-modules/aiosyncthing/default.nix        | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiosyncthing/default.nix b/pkgs/development/python-modules/aiosyncthing/default.nix
index 7bb23bce17ec..08e1599f4597 100644
--- a/pkgs/development/python-modules/aiosyncthing/default.nix
+++ b/pkgs/development/python-modules/aiosyncthing/default.nix
@@ -9,22 +9,25 @@
   pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
+  setuptools,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aiosyncthing";
   version = "0.6.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhulik";
-    repo = pname;
-    rev = "v${version}";
+    repo = "aiosyncthing";
+    tag = "v${version}";
     hash = "sha256-vn8S2/kRW5C2Hbes9oLM4LGm1jWWK0zeLdujR14y6EI=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     yarl
   ];
@@ -45,7 +48,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python client for the Syncthing REST API";
     homepage = "https://github.com/zhulik/aiosyncthing";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/zhulik/aiosyncthing/releases/tag/v${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
