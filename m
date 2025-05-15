From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] fix: delete reproducible
Date: Thu, 15 May 2025 19:12:29 +0000
Message-ID: <407434.patch.60f39b66f57f@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/60f39b66f57f45ef248ac16ba72bd943bc9ba323
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index d0afad44da86..a676deeb6d92 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -127,7 +127,7 @@
 
                 # sometimes a .deno dir is slipped into a node_modules package
                 # it's unclear why. but it can just be deleted
-                find -L ./node_modules/* -name ".deno" -type d | xargs rm -rf
+                find -L ./node_modules -name ".deno" -type d | sort -r | head -n-1 | xargs rm -rf
               fi
 
               rm -f "$DENO_DIR"/dep_analysis_cache_v2-shm
