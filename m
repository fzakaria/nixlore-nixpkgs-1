From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/os-release: make default_hostname distroId
Date: Wed, 27 Nov 2024 12:57:53 +0000
Message-ID: <359571.patch.5a6ea278da9a@nixpkgs.nixlore.dev>
In-Reply-To: <359571@nixpkgs.nixlore.dev>
References: <359571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359571/commits/5a6ea278da9a822471410a0e0f7a743527adc39a
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index f77261b162a6..9e9d5f9de4e7 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -41,7 +41,7 @@ let
       IMAGE_VERSION = optionalString (config.system.image.version != null) config.system.image.version;
       VARIANT = optionalString (cfg.variantName != null) cfg.variantName;
       VARIANT_ID = optionalString (cfg.variant_id != null) cfg.variant_id;
-      DEFAULT_HOSTNAME = config.networking.fqdnOrHostName;
+      DEFAULT_HOSTNAME = config.system.nixos.distroId;
       SUPPORT_END = "2025-06-30";
     };
 
