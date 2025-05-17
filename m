From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiocache: cleanup
Date: Sat, 17 May 2025 20:34:17 +0000
Message-ID: <408123.patch.9d17e1645a22@nixpkgs.nixlore.dev>
In-Reply-To: <408123@nixpkgs.nixlore.dev>
References: <408123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408123/commits/9d17e1645a2212e765d1133ae9b421d9fca0e695
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ac3330d26905e22ff1264a366179847e974c601)
---
 pkgs/development/python-modules/aiocache/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiocache/default.nix b/pkgs/development/python-modules/aiocache/default.nix
index 82452e6b1a03..70f75ca6f7b7 100644
--- a/pkgs/development/python-modules/aiocache/default.nix
+++ b/pkgs/development/python-modules/aiocache/default.nix
@@ -12,7 +12,6 @@
   pytest-mock,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   redis,
   redisTestHook,
   setuptools,
@@ -23,8 +22,6 @@ buildPythonPackage rec {
   version = "0.12.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiocache";
@@ -77,11 +74,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiocache" ];
 
-  meta = with lib; {
-    description = "Python API Rate Limit Decorator";
+  meta = {
+    description = "Asyncio cache supporting multiple backends (memory, redis, memcached, etc.)";
     homepage = "https://github.com/aio-libs/aiocache";
     changelog = "https://github.com/aio-libs/aiocache/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
