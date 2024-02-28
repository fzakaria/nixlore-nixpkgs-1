From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gns3-server: fix ubridge_path
Date: Wed, 28 Feb 2024 14:08:11 +0000
Message-ID: <292095.patch.11a465128124@nixpkgs.nixlore.dev>
In-Reply-To: <292095@nixpkgs.nixlore.dev>
References: <292095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292095/commits/11a46512812442577d8686b2b1d6ac1fe3a81137
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/gns3-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
index 25583765de67..fbe136513fa9 100644
--- a/nixos/modules/services/networking/gns3-server.nix
+++ b/nixos/modules/services/networking/gns3-server.nix
@@ -150,7 +150,7 @@ in {
         };
       }
       (lib.mkIf (cfg.ubridge.enable) {
-        Server.ubridge_path = lib.mkDefault (lib.getExe cfg.ubridge.package);
+        Server.ubridge_path = lib.mkDefault "/run/wrappers/bin/ubridge";
       })
       (lib.mkIf (cfg.auth.enable) {
         Server = {
