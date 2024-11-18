From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.a2wsgi: fix build
Date: Mon, 18 Nov 2024 06:41:25 +0000
Message-ID: <356884.patch.38409c6245bd@nixpkgs.nixlore.dev>
In-Reply-To: <356884@nixpkgs.nixlore.dev>
References: <356884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356884/commits/38409c6245bd781fa53a9600eb16498ff3b8a044
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12d536207f37c5552374ea94c064b506915999ff)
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
