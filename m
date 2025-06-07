From: "averyv" <avery@averyv.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pihole-ftl: Use piholePackage instead of pkgs.pihole
Date: Sat, 07 Jun 2025 17:17:51 +0000
Message-ID: <414796.patch.88c7de53bb01@nixpkgs.nixlore.dev>
In-Reply-To: <414796@nixpkgs.nixlore.dev>
References: <414796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414796/commits/88c7de53bb017c7a29eeeab13886c19aab8f5b28
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow user overrides.
---
 nixos/modules/services/networking/pihole-ftl-setup-script.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pihole-ftl-setup-script.nix b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
index 2b4d2a571cd4..96c0c224aeb1 100644
--- a/nixos/modules/services/networking/pihole-ftl-setup-script.nix
+++ b/nixos/modules/services/networking/pihole-ftl-setup-script.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  pihole = pkgs.pihole;
+  pihole = cfg.piholePackage;
   makePayload =
     list:
     builtins.toJSON {
