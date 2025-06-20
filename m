From: "Fang Deng" <fang@elfang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] rime-wanxiang: fix linting
Date: Fri, 20 Jun 2025 02:28:49 +0000
Message-ID: <418310.patch.1e8f0fd84eef@nixpkgs.nixlore.dev>
In-Reply-To: <418310@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310/commits/1e8f0fd84eefb3a3102478e3c7f82ab3e8e322ad
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index d007046e3e86..1006380e399d 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  dataUpdater = callPackage ./data-updater.nix {};
+  dataUpdater = callPackage ./data-updater.nix { };
 
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -109,7 +109,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/amzxyz/rime_wanxiang/releases";
     changelog = "https://github.com/amzxyz/rime_wanxiang/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.cc-by-40;
-    maintainers = with lib.maintainers; [ rc-zb peromage];
+    maintainers = with lib.maintainers; [
+      rc-zb
+      peromage
+    ];
     platforms = lib.platforms.all;
   };
 })
