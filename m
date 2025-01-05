From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homepage-dashboard: use subshell instead of pushd/popd
Date: Sun, 05 Jan 2025 20:43:36 +0000
Message-ID: <371248.patch.472aa919afd6@nixpkgs.nixlore.dev>
In-Reply-To: <371248@nixpkgs.nixlore.dev>
References: <371248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371248/commits/472aa919afd6a8cd01fc172ffa225fccd65d8663
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find less state easier to reason about.
---
 pkgs/servers/homepage-dashboard/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
index aff2631f740b..c926afc3a32f 100644
--- a/pkgs/servers/homepage-dashboard/default.nix
+++ b/pkgs/servers/homepage-dashboard/default.nix
@@ -78,9 +78,7 @@ buildNpmPackage rec {
     # This patch ensures that the cache implementation respects the env
     # variable `HOMEPAGE_CACHE_DIR`, which is set by default in the
     # wrapper below.
-    pushd $out
-    patch -p1 <${./prerender_cache_path.patch}
-    popd
+    (cd "$out" && patch -p1 <${./prerender_cache_path.patch})
 
     makeWrapper $out/share/homepage/server.js $out/bin/homepage \
       --set-default PORT 3000 \
