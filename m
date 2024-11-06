From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat-uos: Add hidpi scale support
Date: Wed, 06 Nov 2024 06:49:57 +0000
Message-ID: <353957.patch.ce43a2bab8d7@nixpkgs.nixlore.dev>
In-Reply-To: <353957@nixpkgs.nixlore.dev>
References: <353957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353957/commits/ce43a2bab8d708965785e646cc12b7bda7689328
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat-uos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 63b47dde8500..de9ce6480b19 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -272,6 +272,7 @@ buildFHSEnv {
   inherit (wechat) name meta;
   runScript = writeShellScript "wechat-uos-launcher" ''
     export QT_QPA_PLATFORM=xcb
+    export QT_AUTO_SCREEN_SCALE_FACTOR=1
     export LD_LIBRARY_PATH=${lib.makeLibraryPath wechat-uos-runtime}
 
     if [[ ''${XMODIFIERS} =~ fcitx ]]; then
