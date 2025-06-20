From: "Fang Deng" <fang@elfang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] rime-wanxiang: update meta info
Date: Fri, 20 Jun 2025 02:28:48 +0000
Message-ID: <418310.patch.048df1e3c60e@nixpkgs.nixlore.dev>
In-Reply-To: <418310@nixpkgs.nixlore.dev>
References: <418310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418310/commits/048df1e3c60e153875d12d3c98bca987411050a9
X-GitHub-Login: peromage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index 0d4b464f9e64..d007046e3e86 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -98,14 +98,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       package. Same goes for dictionary releases.
 
       To make it easier updating grammar model and dictionaries, users can
-      run the helper script `update-rime-wanxiang-data` shipped with this
-      package.
+      run the helper script `rime-wanxiang-data-updater` shipped with this
+      package.  It is disabled by default.  Use override to enable it.
+
+      ```nix
+      pkgs.rime-wanxiang.override { useDataUpdater = true; }
+      ```
     '';
     homepage = "https://github.com/amzxyz/rime_wanxiang";
     downloadPage = "https://github.com/amzxyz/rime_wanxiang/releases";
     changelog = "https://github.com/amzxyz/rime_wanxiang/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.cc-by-40;
-    maintainers = with lib.maintainers; [ rc-zb ];
+    maintainers = with lib.maintainers; [ rc-zb peromage];
     platforms = lib.platforms.all;
   };
 })
