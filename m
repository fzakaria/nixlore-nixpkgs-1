From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fixup! Apply review suggestions
Date: Fri, 21 Feb 2025 15:30:04 +0000
Message-ID: <383973.patch.718746448b8c@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973/commits/718746448b8cf7864bafe6fdb0b3ce00724c619e
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index cb3e7eba2bb3..617790c8aa61 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -270,12 +270,14 @@ in
         let
           fromAttrs = { enable, openFirewall, ... }: enable && openFirewall;
         in
-        [
-          {
-            allowedUDPPorts =
-              (lib.optional (fromAttrs cfg.mdns) 5353)
-              ++ (lib.optional (lib.isAttrs cfg.llmnr && fromAttrs cfg.llmnr) 5355);
-          }
+        lib.mkMerge [
+          (mkIf (fromAttrs cfg.mdns) {
+            allowedUDPPorts = [ 5353 ];
+          })
+
+          (mkIf (if lib.isAttrs cfg.llmnr then mkZeroConf cfg.llmnr else false) {
+            allowedUDPPorts = [ 5355 ];
+          })
         ];
     })
 
