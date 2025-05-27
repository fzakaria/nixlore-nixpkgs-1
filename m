From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/graphical-desktop: add sessions to pathsToLink
Date: Tue, 27 May 2025 20:12:06 +0000
Message-ID: <411518.patch.f6f7e1d26a81@nixpkgs.nixlore.dev>
In-Reply-To: <411518@nixpkgs.nixlore.dev>
References: <411518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411518/commits/f6f7e1d26a813508997ec9a9ff614f95f9e916d2
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds /share/xsessions and /share/wayland-sessions to pathsToLink,
otherwise some desktopManagers are not found by the displayManager
---
 nixos/modules/services/misc/graphical-desktop.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index 7f1e9b39210c..42aa44dde0da 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -45,6 +45,11 @@ in
         nixos-icons # needed for gnome and pantheon about dialog, nixos-manual and maybe more
         xdg-utils
       ];
+      # needed for some display managers to locate desktop manager sessions
+      pathsToLink = [
+        "/share/xsessions"
+        "/share/wayland-sessions"
+      ];
     };
 
     fonts.enableDefaultPackages = lib.mkDefault true;
