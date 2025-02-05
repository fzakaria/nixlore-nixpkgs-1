From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/96] python313Packages.homematicip: fix tests
Date: Wed, 05 Feb 2025 19:52:00 +0000
Message-ID: <379685.patch.5038de449c22@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/5038de449c22d61a06e5ac4294ef815e259ce852
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homematicip/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index b639e2f8e4da..70d4c492c761 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -10,7 +10,7 @@
   pythonAtLeast,
   pythonOlder,
   pytest-aiohttp,
-  pytest-asyncio,
+  pytest-asyncio_0_21,
   requests,
   setuptools,
   setuptools-scm,
@@ -48,8 +48,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aiohttp-wsgi
-    pytest-aiohttp
-    pytest-asyncio
+    (pytest-aiohttp.override {
+      pytest-asyncio = pytest-asyncio_0_21;
+    })
+    pytest-asyncio_0_21
     pytest7CheckHook
   ];
 
