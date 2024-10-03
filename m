From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] python312Packages.python-matter-server: 6.3.0 -> 6.6.0
Date: Thu, 03 Oct 2024 02:49:32 +0000
Message-ID: <346048.patch.7b2b527b3142@nixpkgs.nixlore.dev>
In-Reply-To: <346048@nixpkgs.nixlore.dev>
References: <346048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346048/commits/7b2b527b31425a91e7934a1a8c5c044c9a945401
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-matter-server/compare/refs/tags/6.3.0...6.6.0

Changelog: https://github.com/home-assistant-libs/python-matter-server/releases/tag/6.6.0
---
 .../python-modules/python-matter-server/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
index 453bf9b8b7c2..8a736730ef54 100644
--- a/pkgs/development/python-modules/python-matter-server/default.nix
+++ b/pkgs/development/python-modules/python-matter-server/default.nix
@@ -24,6 +24,7 @@
   zeroconf,
 
   # tests
+  aioresponses,
   python,
   pytest,
   pytest-aiohttp,
@@ -55,7 +56,7 @@ in
 
 buildPythonPackage rec {
   pname = "python-matter-server";
-  version = "6.3.0";
+  version = "6.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -64,7 +65,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "python-matter-server";
     rev = "refs/tags/${version}";
-    hash = "sha256-/e7U0knkWQq9PnTimA2/ncNTyekx7QOcFEdtJHUcb9I=";
+    hash = "sha256-g+97a/X0FSapMLfdW6iNf1akkHGLqCmHYimQU/M6loo=";
   };
 
   patches = [
@@ -105,6 +106,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    aioresponses
     pytest-aiohttp
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
