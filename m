From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.a2wsgi: fix build
Date: Wed, 13 Nov 2024 12:23:36 +0000
Message-ID: <355656.patch.12d536207f37@nixpkgs.nixlore.dev>
In-Reply-To: <355656@nixpkgs.nixlore.dev>
References: <355656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355656/commits/12d536207f37c5552374ea94c064b506915999ff
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/a2wsgi/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/a2wsgi/default.nix b/pkgs/development/python-modules/a2wsgi/default.nix
index 99c6253d0977..e9a90937760d 100644
--- a/pkgs/development/python-modules/a2wsgi/default.nix
+++ b/pkgs/development/python-modules/a2wsgi/default.nix
@@ -7,6 +7,8 @@
   pdm-backend,
   pytest-asyncio,
   pytestCheckHook,
+  starlette,
+  baize,
 }:
 
 buildPythonPackage rec {
@@ -28,10 +30,15 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  meta = with lib; {
+  dependencies = [
+    starlette
+    baize
+  ];
+
+  meta = {
     description = "Convert WSGI app to ASGI app or ASGI app to WSGI app";
     homepage = "https://github.com/abersheeran/a2wsgi";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
 }
