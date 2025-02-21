From: "Rua" <ruawhitepaw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Fixup the fixup
Date: Fri, 21 Feb 2025 15:30:05 +0000
Message-ID: <383973.patch.81181439042f@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973/commits/81181439042fc4ef5a9d707030602c2c696dba50
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 617790c8aa61..aae414a3eb88 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -275,7 +275,7 @@ in
             allowedUDPPorts = [ 5353 ];
           })
 
-          (mkIf (if lib.isAttrs cfg.llmnr then mkZeroConf cfg.llmnr else false) {
+          (mkIf (if lib.isAttrs cfg.llmnr then fromAttrs cfg.llmnr else false) {
             allowedUDPPorts = [ 5355 ];
           })
         ];
