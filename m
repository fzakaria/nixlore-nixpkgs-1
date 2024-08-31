From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fcitx5: replace renamed options in test
Date: Sat, 31 Aug 2024 13:23:17 +0000
Message-ID: <338621.patch.4a7f3e03c14b@nixpkgs.nixlore.dev>
In-Reply-To: <338621@nixpkgs.nixlore.dev>
References: <338621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338621/commits/4a7f3e03c14b11c65e43b29f1b71e17c6191fc80
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fcitx5/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/fcitx5/default.nix b/nixos/tests/fcitx5/default.nix
index feea621f6b5b..379615bd4413 100644
--- a/nixos/tests/fcitx5/default.nix
+++ b/nixos/tests/fcitx5/default.nix
@@ -14,22 +14,20 @@ rec {
       pkgs.alacritty
     ];
 
-    services.xserver = {
+    services.displayManager.autoLogin = {
       enable = true;
+      user = "alice";
+    };
 
-      displayManager = {
-        lightdm.enable = true;
-        autoLogin = {
-          enable = true;
-          user = "alice";
-        };
-      };
-
+    services.xserver = {
+      enable = true;
+      displayManager.lightdm.enable = true;
       desktopManager.xfce.enable = true;
     };
 
     i18n.inputMethod = {
-      enabled = "fcitx5";
+      enable = true;
+      type = "fcitx5";
       fcitx5.addons = [
         pkgs.fcitx5-chinese-addons
         pkgs.fcitx5-hangul
