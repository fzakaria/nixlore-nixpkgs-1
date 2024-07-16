From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/miriway: enable xdg.* explicitly
Date: Tue, 16 Jul 2024 17:30:17 +0000
Message-ID: <327703.patch.6e169c8d7217@nixpkgs.nixlore.dev>
In-Reply-To: <327703@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703/commits/6e169c8d721750fb14de59d30b4ee9a41e27b5f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/miriway.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/miriway.nix b/nixos/modules/programs/miriway.nix
index ab7bccad18ea..a0fb91474709 100644
--- a/nixos/modules/programs/miriway.nix
+++ b/nixos/modules/programs/miriway.nix
@@ -79,7 +79,13 @@ in
     # To make the Miriway session available if a display manager like SDDM is enabled:
     services.displayManager.sessionPackages = [ pkgs.miriway ];
 
-    xdg.icons.enable = true;
+    xdg = {
+      autostart.enable = true;
+      icons.enable = true;
+      menus.enable = true;
+      mime.enable = true;
+      sounds.enable = true;
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ OPNA2608 ];
