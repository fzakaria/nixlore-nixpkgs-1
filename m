From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] nixos/modules/.../sxwm.nix: replaced with lib; with explicit declaration in each function
Date: Mon, 19 May 2025 12:09:58 +0000
Message-ID: <408696.patch.ead489077aa9@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/ead489077aa9a0dcc4d79b1ce82b70704748db48
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/sxwm.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/sxwm.nix b/nixos/modules/services/x11/window-managers/sxwm.nix
index 9492c9c11ddc..5daae63731fd 100644
--- a/nixos/modules/services/x11/window-managers/sxwm.nix
+++ b/nixos/modules/services/x11/window-managers/sxwm.nix
@@ -5,8 +5,6 @@
   ...
 }:
 
-with lib;
-
 let
 
   cfg = config.services.xserver.windowManager.sxwm;
@@ -18,12 +16,12 @@ in
   ###### interface
 
   options = {
-    services.xserver.windowManager.sxwm.enable = mkEnableOption "sxwm";
+    services.xserver.windowManager.sxwm.enable = lib.mkEnableOption "sxwm";
   };
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
 
     services.xserver.windowManager.session = singleton {
       name = "sxwm";
