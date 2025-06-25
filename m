From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redisTestHook: fix failure when run directory already exists
Date: Wed, 25 Jun 2025 09:14:15 +0000
Message-ID: <419823.patch.99705f81b471@nixpkgs.nixlore.dev>
In-Reply-To: <419823@nixpkgs.nixlore.dev>
References: <419823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419823/commits/99705f81b47123f87ae2807659cd9198cfb8a733
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redisTestHook/redis-test-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redisTestHook/redis-test-hook.sh b/pkgs/by-name/re/redisTestHook/redis-test-hook.sh
index f2f0dd529583..f411e53e3227 100644
--- a/pkgs/by-name/re/redisTestHook/redis-test-hook.sh
+++ b/pkgs/by-name/re/redisTestHook/redis-test-hook.sh
@@ -7,7 +7,7 @@ redisStart() {
     redisTestPort=6379
   fi
 
-  mkdir "$NIX_BUILD_TOP/run"
+  mkdir -p "$NIX_BUILD_TOP/run"
 
   if [[ "${REDIS_SOCKET:-}" == "" ]]; then
     REDIS_SOCKET="$NIX_BUILD_TOP/run/redis.sock"
