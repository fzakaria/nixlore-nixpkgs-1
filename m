From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: add desktop entry
Date: Thu, 12 Sep 2024 04:48:53 +0000
Message-ID: <341297.patch.2807cd3fac4c@nixpkgs.nixlore.dev>
In-Reply-To: <341297@nixpkgs.nixlore.dev>
References: <341297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341297/commits/2807cd3fac4cb39c05bfb832f767b070fc0d48dd
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 5499a5e74270..86cb3cfe303c 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -8,6 +8,8 @@
   wrapGAppsHook3,
   v2ray-geoip,
   v2ray-domain-list-community,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 let
   pname = "clash-verge-rev";
@@ -101,7 +103,22 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     wrapGAppsHook3
+    copyDesktopItems
   ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "clash-verge";
+      exec = "clash-verge";
+      comment = "Clash Verge Rev";
+      type = "Application";
+      icon = "clash-verge";
+      desktopName = "Clash Verge Rev";
+      terminal = false;
+      categories = [ "Network" ];
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 
