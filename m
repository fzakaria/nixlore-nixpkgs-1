From: "Menken Philipp" <mepzbo@bosch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualbox: Enable virtualbox guest additions module on aarch64
Date: Fri, 27 Jun 2025 15:06:09 +0000
Message-ID: <420556.patch.bb36ed77b8e0@nixpkgs.nixlore.dev>
In-Reply-To: <420556@nixpkgs.nixlore.dev>
References: <420556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420556/commits/bb36ed77b8e0edb2e09f09e01a131c60df930245
X-GitHub-Login: ahbrosha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-guest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index 68731ddc1783..66b0aeb83c7a 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -104,7 +104,7 @@ in
       {
         assertions = [
           {
-            assertion = pkgs.stdenv.hostPlatform.isx86;
+            assertion = pkgs.stdenv.hostPlatform.isx86 || pkgs.stdenv.hostPlatform.isAarch64;
             message = "Virtualbox not currently supported on ${pkgs.stdenv.hostPlatform.system}";
           }
         ];
