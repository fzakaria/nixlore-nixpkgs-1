From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dwm-status: don't disable upower
Date: Fri, 19 Jan 2024 18:42:57 +0000
Message-ID: <282117.patch.4e5de4ef9598@nixpkgs.nixlore.dev>
In-Reply-To: <282117@nixpkgs.nixlore.dev>
References: <282117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282117/commits/4e5de4ef9598e9777aac542ee83bb4f34bc4d6fa
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously if the user enables this module but doesn't use the battery
feature, the user can't enable upower (at least without lib.mkForce).
---
 nixos/modules/services/misc/dwm-status.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
index 927561270a79..0c37c3f5eb94 100644
--- a/nixos/modules/services/misc/dwm-status.nix
+++ b/nixos/modules/services/misc/dwm-status.nix
@@ -49,7 +49,7 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    services.upower.enable = lib.elem "battery" cfg.order;
+    services.upower.enable = lib.mkIf (lib.elem "battery" cfg.order) true;
 
     systemd.user.services.dwm-status = {
       description = "Highly performant and configurable DWM status service";
