From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] redisTestHook: wait for socket to be ready
Date: Tue, 01 Apr 2025 18:21:06 +0000
Message-ID: <395246.patch.8ef5de830e8a@nixpkgs.nixlore.dev>
In-Reply-To: <395246@nixpkgs.nixlore.dev>
References: <395246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395246/commits/8ef5de830e8aaaa1ec547038433e153d02de2bb0
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing Redis with Valkey in 1c1e56fb1644fc1411bb9236d747d885e7200d32 exposed some kind of race condition in redisTestHook.
I'm not sure why, but waiting for the socket to exist fixes the infinite loop.
---
 pkgs/by-name/re/redisTestHook/redis-test-hook.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/redisTestHook/redis-test-hook.sh b/pkgs/by-name/re/redisTestHook/redis-test-hook.sh
index 58496021760c..f7f4a54adf57 100644
--- a/pkgs/by-name/re/redisTestHook/redis-test-hook.sh
+++ b/pkgs/by-name/re/redisTestHook/redis-test-hook.sh
@@ -22,6 +22,9 @@ redisStart() {
   REDIS_PID=$!
 
   echo 'waiting for redis to be ready'
+  until [[ -S "$REDIS_SOCKET" ]] ; do
+    sleep 1
+  done
   while ! @cli@ --scan -s "$REDIS_SOCKET" ; do
     sleep 1
   done
