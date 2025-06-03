From: "Masum Reza" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/graphical-desktop: add sessions to pathsToLink (#411518)"
Date: Tue, 03 Jun 2025 18:03:10 +0000
Message-ID: <413675.patch.74fd0aedf858@nixpkgs.nixlore.dev>
In-Reply-To: <413675@nixpkgs.nixlore.dev>
References: <413675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413675/commits/74fd0aedf8587cd651106651e7e26af32ef7c0da
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fbb577d3c5efd3e49bb85b6aa5e70c724a4f873e.
---
 nixos/modules/services/misc/graphical-desktop.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index 42aa44dde0da..7f1e9b39210c 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -45,11 +45,6 @@ in
         nixos-icons # needed for gnome and pantheon about dialog, nixos-manual and maybe more
         xdg-utils
       ];
-      # needed for some display managers to locate desktop manager sessions
-      pathsToLink = [
-        "/share/xsessions"
-        "/share/wayland-sessions"
-      ];
     };
 
     fonts.enableDefaultPackages = lib.mkDefault true;
