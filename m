From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/61] python313Packages.async-interrupt: 1.2.0 -> 1.2.2
Date: Sun, 02 Mar 2025 20:03:34 +0000
Message-ID: <386461.patch.63b6c596b136@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/63b6c596b1363afc528deaf29232887e8a496966
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/async_interrupt/compare/refs/tags/v1.2.0...v1.2.2

Changelog: https://github.com/bdraco/async_interrupt/blob/1.2.2/CHANGELOG.md
---
 .../python-modules/async-interrupt/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/async-interrupt/default.nix b/pkgs/development/python-modules/async-interrupt/default.nix
index 1e29876f17b3..5bf276c12eb6 100644
--- a/pkgs/development/python-modules/async-interrupt/default.nix
+++ b/pkgs/development/python-modules/async-interrupt/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "async-interrupt";
-  version = "1.2.0";
+  version = "1.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,10 +20,10 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "async_interrupt";
     tag = "v${version}";
-    hash = "sha256-opV5h3aLDDpjlRZRZ9OnrPjUOf/i7g+B9T6msk8wtgI=";
+    hash = "sha256-M0ftyHstBP7+6M2b6yV33mSuO4B8QF3ixRvNJ/WeSEA=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
   nativeCheckInputs = [
     pytest-asyncio
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Context manager to raise an exception when a future is done";
     homepage = "https://github.com/bdraco/async_interrupt";
-    changelog = "https://github.com/bdraco/async_interrupt/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/bdraco/async_interrupt/blob/${src.tag}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
