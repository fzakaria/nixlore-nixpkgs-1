From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "nixos/telepathy: drop removed logger package"
Date: Wed, 23 Apr 2025 15:16:36 +0000
Message-ID: <401149.patch.f6fbd903060f@nixpkgs.nixlore.dev>
In-Reply-To: <401149@nixpkgs.nixlore.dev>
References: <401149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401149/commits/f6fbd903060f2f62225d10a43dbf41e1e152d98e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 372786f83206ab06dde305e832e708f56c58cea4.
---
 nixos/modules/services/desktops/telepathy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktops/telepathy.nix b/nixos/modules/services/desktops/telepathy.nix
index cfab2c3a413f..d4aac1aa0c26 100644
--- a/nixos/modules/services/desktops/telepathy.nix
+++ b/nixos/modules/services/desktops/telepathy.nix
@@ -41,6 +41,7 @@
     # Enable runtime optional telepathy in gnome-shell
     services.xserver.desktopManager.gnome.sessionPath = with pkgs; [
       telepathy-glib
+      telepathy-logger
     ];
   };
 
