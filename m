From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] nixos/modules/.../sxwm.nix: fixed syntax error, missing lib call in singleton
Date: Mon, 19 May 2025 12:09:59 +0000
Message-ID: <408696.patch.682795a44e7a@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/682795a44e7ab548562c83d8c583dc5b2053b9f1
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/sxwm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/sxwm.nix b/nixos/modules/services/x11/window-managers/sxwm.nix
index 5daae63731fd..e62828caf858 100644
--- a/nixos/modules/services/x11/window-managers/sxwm.nix
+++ b/nixos/modules/services/x11/window-managers/sxwm.nix
@@ -23,7 +23,7 @@ in
 
   config = lib.mkIf cfg.enable {
 
-    services.xserver.windowManager.session = singleton {
+    services.xserver.windowManager.session = lib.singleton {
       name = "sxwm";
       start = ''
         ${pkgs.sxwm}/bin/sxwm &
