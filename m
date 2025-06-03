From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat-uos: Fix icon missing on GNOME
Date: Tue, 03 Jun 2025 07:24:02 +0000
Message-ID: <413506.patch.4bdc2a156db8@nixpkgs.nixlore.dev>
In-Reply-To: <413506@nixpkgs.nixlore.dev>
References: <413506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413506/commits/4bdc2a156db80b996682986a37a8ed68bb031a4a
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat-uos/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 02d8935bf1c4..4e40b4ade627 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -210,6 +210,12 @@ buildFHSEnv {
 
     substituteInPlace $out/share/applications/com.tencent.wechat.desktop \
       --replace-quiet 'Exec=/usr/bin/wechat' "Exec=$out/bin/wechat-uos --"
+
+    # See https://github.com/NixOS/nixpkgs/issues/413491
+    sed -i \
+      -e '/\[Desktop Entry\]/a\' \
+      -e 'StartupWMClass=wechat' \
+      $out/share/applications/com.tencent.wechat.desktop
   '';
   targetPkgs = pkgs: [ wechat-uos-env ];
 
