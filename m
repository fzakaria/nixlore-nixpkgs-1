From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/inadyn: fix defaultText
Date: Mon, 24 Feb 2025 13:49:29 +0000
Message-ID: <384773.patch.9d2e28a82ecc@nixpkgs.nixlore.dev>
In-Reply-To: <384773@nixpkgs.nixlore.dev>
References: <384773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384773/commits/9d2e28a82eccf8394fa7dc58be5b0ae79c31b693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/inadyn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
index a2684f2aee4d..5507c7b0ebc6 100644
--- a/nixos/modules/services/networking/inadyn.nix
+++ b/nixos/modules/services/networking/inadyn.nix
@@ -146,7 +146,7 @@ in
           options = {
             allow-ipv6 = lib.mkOption {
               default = config.networking.enableIPv6;
-              defaultText = "`config.networking.enableIPv6`";
+              defaultText = lib.literalExpression "config.networking.enableIPv6";
               description = "Whether to get IPv6 addresses from interfaces.";
               type = bool;
             };
