From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gnome: Fix eval for gnome-flashback
Date: Mon, 26 Aug 2024 11:49:07 +0000
Message-ID: <337452.patch.32eeaa50134a@nixpkgs.nixlore.dev>
In-Reply-To: <337452@nixpkgs.nixlore.dev>
References: <337452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337452/commits/32eeaa50134aa425fe7fcf24041cd2801be40753
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: Default graphical session, 'gnome-flashback-metacity', not found.

Fixes f192bd9e5cc9bd42783c1b5e7f8b8538c1285cd6.
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 8b57dfe686d4..678ba1b12307 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -52,7 +52,7 @@ let
 
   flashbackEnabled = cfg.flashback.enableMetacity || lib.length cfg.flashback.customSessions > 0;
   flashbackWms = lib.optional cfg.flashback.enableMetacity {
-    wmName = "pkgs.metacity";
+    wmName = "metacity";
     wmLabel = "Metacity";
     wmCommand = "${pkgs.metacity}/bin/metacity";
     enableGnomePanel = true;
