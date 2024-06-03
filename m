From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tests/armagetronad: increase memory allocation
Date: Mon, 03 Jun 2024 06:59:30 +0000
Message-ID: <316823.patch.da4c9eb47b5a@nixpkgs.nixlore.dev>
In-Reply-To: <316823@nixpkgs.nixlore.dev>
References: <316823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316823/commits/da4c9eb47b5af5e64bd10836b133cab71e731bcb
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/armagetronad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/armagetronad.nix b/nixos/tests/armagetronad.nix
index ca93ce8fb6c5..0fe197860a54 100644
--- a/nixos/tests/armagetronad.nix
+++ b/nixos/tests/armagetronad.nix
@@ -13,7 +13,7 @@ let
 
     { imports = [ ./common/user-account.nix ./common/x11.nix ];
       hardware.graphics.enable = true;
-      virtualisation.memorySize = 256;
+      virtualisation.memorySize = 384;
       environment = {
         systemPackages = [ pkgs.armagetronad ];
         variables.XAUTHORITY = "/home/${user}/.Xauthority";
