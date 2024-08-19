From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/wayland-session: force running xdg autostart for WM-only sessions
Date: Mon, 19 Aug 2024 05:14:29 +0000
Message-ID: <335732.patch.ad1684cd4836@nixpkgs.nixlore.dev>
In-Reply-To: <335732@nixpkgs.nixlore.dev>
References: <335732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335732/commits/ad1684cd483611d660371b2eb9043c37eefc2079
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b2a2824b39888364738c5fca848aa2508366110)
---
 nixos/modules/programs/wayland/wayland-session.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
index 094af8388c72..49b078d34a02 100644
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ b/nixos/modules/programs/wayland/wayland-session.nix
@@ -20,4 +20,8 @@
   };
 
   xdg.portal.wlr.enable = wlr-portal;
+
+  # Window manager only sessions (unlike DEs) don't handle XDG
+  # autostart files, so force them to run the service
+  services.xserver.desktopManager.runXdgAutostartIfNone = lib.mkDefault true;
 }
