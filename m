From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/os-release: make default_hostname distroId
Date: Fri, 29 Nov 2024 22:54:48 +0000
Message-ID: <360251.patch.8b24d59d1c23@nixpkgs.nixlore.dev>
In-Reply-To: <360251@nixpkgs.nixlore.dev>
References: <360251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360251/commits/8b24d59d1c235588285439c3db34d439817afb1e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a6ea278da9a822471410a0e0f7a743527adc39a)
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
 
