From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] python313Packages.aioweenect: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:24 +0000
Message-ID: <384002.patch.8b332d6fd418@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/8b332d6fd418ef14b36b21f2996d53782a76bf1b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioweenect/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioweenect/default.nix b/pkgs/development/python-modules/aioweenect/default.nix
index f1074a83ed59..dda6c9234ce4 100644
--- a/pkgs/development/python-modules/aioweenect/default.nix
+++ b/pkgs/development/python-modules/aioweenect/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   hatchling,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -26,7 +27,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "--cov --cov-report term-missing --cov=src/aioweenect --asyncio-mode=auto" ""
+      --replace-fail "--asyncio-mode=auto" ""
   '';
 
   pythonRelaxDeps = [ "aiohttp" ];
@@ -38,6 +39,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
   ];
 
