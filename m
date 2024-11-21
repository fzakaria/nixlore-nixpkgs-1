From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python312Packages.redis-om: use redisTestHook
Date: Thu, 21 Nov 2024 12:04:39 +0000
Message-ID: <357879.patch.32e3945c9696@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/32e3945c9696ebef990f5994d137b98a6ac3ef51
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redis-om/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
index c5c9c5a238d6..be929f9cd306 100644
--- a/pkgs/development/python-modules/redis-om/default.nix
+++ b/pkgs/development/python-modules/redis-om/default.nix
@@ -12,9 +12,9 @@
   pydantic,
   python-ulid,
   redis,
+  redisTestHook,
   types-redis,
   typing-extensions,
-  pkgs,
   pytest-asyncio,
   pytestCheckHook,
 }:
@@ -61,17 +61,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    redisTestHook
   ];
 
-  preCheck = ''
-    ${pkgs.redis}/bin/redis-server &
-    REDIS_PID=$!
-  '';
-
-  postCheck = ''
-    kill $REDIS_PID
-  '';
-
   # probably require redisearch
   # https://github.com/redis/redis-om-python/issues/532
   doCheck = false;
