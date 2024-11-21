From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] irrd: use redisTestHook
Date: Thu, 21 Nov 2024 12:04:33 +0000
Message-ID: <357879.patch.1f4f4cd76910@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/1f4f4cd76910b90b5fd139e56f39ac100a72632a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irrd/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
index d1c7a1903ec0..9f48eaec0700 100644
--- a/pkgs/by-name/ir/irrd/package.nix
+++ b/pkgs/by-name/ir/irrd/package.nix
@@ -7,6 +7,7 @@
 , postgresql
 , postgresqlTestHook
 , redis
+, redisTestHook
 }:
 
 let
@@ -85,6 +86,7 @@ py.pkgs.buildPythonPackage rec {
   nativeCheckInputs = [
     git
     redis
+    redisTestHook
     postgresql
     postgresqlTestHook
   ] ++ (with py.pkgs; [
@@ -141,14 +143,6 @@ py.pkgs.buildPythonPackage rec {
   ] ++ py.pkgs.uvicorn.optional-dependencies.standard;
 
   preCheck = ''
-    redis-server &
-    REDIS_PID=$!
-
-    while ! redis-cli --scan ; do
-      echo waiting for redis
-      sleep 1
-    done
-
     export SMTPD_HOST=127.0.0.1
     export IRRD_DATABASE_URL="postgres:///$PGDATABASE"
     export IRRD_REDIS_URL="redis://localhost/1"
