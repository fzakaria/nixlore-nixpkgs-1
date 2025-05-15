From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] fix: prune another non reproducible
Date: Thu, 15 May 2025 19:12:25 +0000
Message-ID: <407434.patch.d5a6c08a53d8@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/d5a6c08a53d8c9c9f912efce4f8ab42e63bbb96a
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index ccf5fdbb1dc0..d0afad44da86 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -127,7 +127,7 @@
 
                 # sometimes a .deno dir is slipped into a node_modules package
                 # it's unclear why. but it can just be deleted
-                rm -rf ./node_modules/*/.deno/
+                find -L ./node_modules/* -name ".deno" -type d | xargs rm -rf
               fi
 
               rm -f "$DENO_DIR"/dep_analysis_cache_v2-shm
