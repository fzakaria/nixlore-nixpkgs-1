From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python312Packages.django-cacheops: use redisTestHook
Date: Thu, 21 Nov 2024 12:04:35 +0000
Message-ID: <357879.patch.f1c2a96042c7@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/f1c2a96042c722d6247bcaa48e5eb757bdd57b9a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-cacheops/default.nix    | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
index 022a84e057d2..e44310380b3a 100644
--- a/pkgs/development/python-modules/django-cacheops/default.nix
+++ b/pkgs/development/python-modules/django-cacheops/default.nix
@@ -5,6 +5,7 @@
   django,
   funcy,
   redis,
+  redisTestHook,
   six,
   pytestCheckHook,
   pytest-django,
@@ -53,21 +54,9 @@ buildPythonPackage rec {
     before-after
     nettools
     pkgs.redis
+    redisTestHook
   ];
 
-  preCheck = ''
-    redis-server &
-    REDIS_PID=$!
-    while ! redis-cli --scan ; do
-      echo waiting for redis to be ready
-      sleep 1
-    done
-  '';
-
-  postCheck = ''
-    kill $REDIS_PID
-  '';
-
   DJANGO_SETTINGS_MODULE = "tests.settings";
 
   meta = with lib; {
