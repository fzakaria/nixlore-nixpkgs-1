From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sway: add wlr portal back with mkDefault
Date: Tue, 29 Oct 2024 21:10:17 +0000
Message-ID: <352193.patch.0089fb212c40@nixpkgs.nixlore.dev>
In-Reply-To: <352193@nixpkgs.nixlore.dev>
References: <352193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352193/commits/0089fb212c40be9a5c9c18dbf89efde0b73bfafc
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 1fae6b120074..c63ca87d3491 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -147,9 +147,8 @@ in
       # https://github.com/emersion/xdg-desktop-portal-wlr/blob/master/contrib/wlroots-portals.conf
       # https://github.com/emersion/xdg-desktop-portal-wlr/pull/315
       xdg.portal.config.sway = {
-        # Use xdg-desktop-portal-gtk for every portal interface...
-        default = "gtk";
-        # ... except for the ScreenCast, Screenshot and Secret
+        default = lib.mkDefault [ "wlr" "gtk" ];
+        # use wlr explicitly for screen sharing
         "org.freedesktop.impl.portal.ScreenCast" = "wlr";
         "org.freedesktop.impl.portal.Screenshot" = "wlr";
         # ignore inhibit bc gtk portal always returns as success,
