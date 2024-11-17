From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hyprland: fix reverse logical of set systemd PATH
Date: Sun, 17 Nov 2024 09:08:34 +0000
Message-ID: <356670.patch.91530bdefb35@nixpkgs.nixlore.dev>
In-Reply-To: <356670@nixpkgs.nixlore.dev>
References: <356670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356670/commits/91530bdefb35e63a7664a1e8b455824a257f58b3
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/hyprland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index d00f2a188d6d..9bad3a1e85fe 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -67,7 +67,7 @@ in
     };
 
     systemd.setPath.enable = lib.mkEnableOption null // {
-      default = lib.versionOlder cfg.package.version "0.41.2";
+      default = lib.versionOlder "0.41.2" cfg.package.version;
       defaultText = lib.literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
       example = false;
       description = ''
