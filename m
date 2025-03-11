From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/gnome: disable xorg in gdm
Date: Tue, 11 Mar 2025 07:04:06 +0000
Message-ID: <388902.patch.f6f2b0c90e11@nixpkgs.nixlore.dev>
In-Reply-To: <388902@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902/commits/f6f2b0c90e11cdc44510721333fcd3ef1d366b70
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
index 17fdcf550ca3..2a27031ed800 100644
--- a/nixos/tests/gnome.nix
+++ b/nixos/tests/gnome.nix
@@ -14,6 +14,7 @@
       services.xserver.displayManager = {
         gdm.enable = true;
         gdm.debug = true;
+        gdm.xorg = false;
       };
 
       services.displayManager.autoLogin = {
