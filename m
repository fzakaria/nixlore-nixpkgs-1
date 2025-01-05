From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: prefix nixpkgs-specific env var with NIXPKGS_
Date: Sun, 05 Jan 2025 20:32:22 +0000
Message-ID: <371244.patch.8dbad80e6b73@nixpkgs.nixlore.dev>
In-Reply-To: <371244@nixpkgs.nixlore.dev>
References: <371244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371244/commits/8dbad80e6b73bde72cdd9c096b327946bf02f97f
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought HOMEPAGE_CACHE_DIR was an upstream env var, and it confused me
a lot. Let's prefix it with NIXPKGS_ to make it clear that it's nixpkgs
specific.
---
 nixos/modules/services/misc/homepage-dashboard.nix         | 2 +-
 pkgs/servers/homepage-dashboard/default.nix                | 4 ++--
 pkgs/servers/homepage-dashboard/prerender_cache_path.patch | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index 612a88ed48b5..a4e5b8d2fc8c 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -240,7 +240,7 @@ in
 
         environment = {
           HOMEPAGE_CONFIG_DIR = configDir;
-          HOMEPAGE_CACHE_DIR = "/var/cache/homepage-dashboard";
+          NIXPKGS_HOMEPAGE_CACHE_DIR = "/var/cache/homepage-dashboard";
           PORT = toString cfg.listenPort;
           LOG_TARGETS = lib.mkIf managedConfig "stdout";
         };
diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
index 00308fa2d8c4..3b636a9d8d9d 100644
--- a/pkgs/servers/homepage-dashboard/default.nix
+++ b/pkgs/servers/homepage-dashboard/default.nix
@@ -76,7 +76,7 @@ buildNpmPackage rec {
     # write its prerender cache.
     #
     # This patch ensures that the cache implementation respects the env
-    # variable `HOMEPAGE_CACHE_DIR`, which is set by default in the
+    # variable `NIXPKGS_HOMEPAGE_CACHE_DIR`, which is set by default in the
     # wrapper below.
     pushd $out
     git apply ${./prerender_cache_path.patch}
@@ -85,7 +85,7 @@ buildNpmPackage rec {
     makeWrapper $out/share/homepage/server.js $out/bin/homepage \
       --set-default PORT 3000 \
       --set-default HOMEPAGE_CONFIG_DIR /var/lib/homepage-dashboard \
-      --set-default HOMEPAGE_CACHE_DIR /var/cache/homepage-dashboard
+      --set-default NIXPKGS_HOMEPAGE_CACHE_DIR /var/cache/homepage-dashboard
 
     ${if enableLocalIcons then installLocalIcons else ""}
 
diff --git a/pkgs/servers/homepage-dashboard/prerender_cache_path.patch b/pkgs/servers/homepage-dashboard/prerender_cache_path.patch
index 05746b5601c4..1d8c3b34384a 100644
--- a/pkgs/servers/homepage-dashboard/prerender_cache_path.patch
+++ b/pkgs/servers/homepage-dashboard/prerender_cache_path.patch
@@ -12,7 +12,7 @@ index b1b74d8..a46c80b 100644
          this.fs = ctx.fs;
          this.flushToDisk = ctx.flushToDisk;
 -        this.serverDistDir = ctx.serverDistDir;
-+        this.serverDistDir = path.join(process.env.HOMEPAGE_CACHE_DIR, "homepage");
++        this.serverDistDir = path.join(process.env.NIXPKGS_HOMEPAGE_CACHE_DIR, "homepage");
          this.appDir = !!ctx._appDir;
          if (ctx.maxMemoryCacheSize) {
              this.memoryCache = new _lruCache.default({
