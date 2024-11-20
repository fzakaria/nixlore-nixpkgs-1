From: "Tyson Whitehead" <twhitehead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sway: import NIX_XDG_DESKTOP_PORTAL_DIR for xdg-desktop-portal
Date: Wed, 20 Nov 2024 04:56:04 +0000
Message-ID: <357468.patch.bd62fffc96e8@nixpkgs.nixlore.dev>
In-Reply-To: <357468@nixpkgs.nixlore.dev>
References: <357468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357468/commits/bd62fffc96e8cae744c695de33aef557b8891bf7
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 74fc216569e5..17361998d820 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -125,7 +125,7 @@ in
             # user environments (e.g. required for screen sharing and Pinentry prompts):
             exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
             # enable systemd-integration
-            exec "systemctl --user import-environment {,WAYLAND_}DISPLAY SWAYSOCK; systemctl --user start sway-session.target"
+            exec "systemctl --user import-environment {,WAYLAND_}DISPLAY SWAYSOCK NIX_XDG_DESKTOP_PORTAL_DIR; systemctl --user start sway-session.target"
             exec swaymsg -t subscribe '["shutdown"]' && systemctl --user stop sway-session.target
           '';
         } // lib.optionalAttrs (cfg.package != null) {
