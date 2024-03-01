From: "Bjarne" <14915246+DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-displays: Default to enabled hyprland support
Date: Fri, 01 Mar 2024 10:15:54 +0000
Message-ID: <292512.patch.f0c30a34c80a@nixpkgs.nixlore.dev>
In-Reply-To: <292512@nixpkgs.nixlore.dev>
References: <292512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292512/commits/f0c30a34c80a1a6e035d9fa6fe90881eb6210a11
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``nix-shell -p nwg-displays`` fails on systems using hyprland if support is not enabled. To fix this the default was changed to enable support for hyprland. If users wish to disable it they still can do that.
---
 pkgs/applications/misc/nwg-displays/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
index b73df6de31ee..632ef1abaf85 100644
--- a/pkgs/applications/misc/nwg-displays/default.nix
+++ b/pkgs/applications/misc/nwg-displays/default.nix
@@ -8,7 +8,7 @@
 , pango
 , python310Packages
 , wrapGAppsHook
-, hyprlandSupport ? false
+, hyprlandSupport ? true
 , wlr-randr
 }:
 
