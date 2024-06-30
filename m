From: "Lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tandoor-recipes: enable serving of media files by default
Date: Sun, 30 Jun 2024 14:49:08 +0000
Message-ID: <323604.patch.e8c56de82711@nixpkgs.nixlore.dev>
In-Reply-To: <323604@nixpkgs.nixlore.dev>
References: <323604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323604/commits/e8c56de8271186257019a8a6ccbdabe7d63d0882
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 404 when tandoor is trying to serve recipe images.
---
 nixos/modules/services/misc/tandoor-recipes.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index 1c903d280378..279b8abce284 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -11,6 +11,7 @@ let
     DEBUG = "0";
     DEBUG_TOOLBAR = "0";
     MEDIA_ROOT = "/var/lib/tandoor-recipes";
+    GUNICORN_MEDIA = true;
   } // optionalAttrs (config.time.timeZone != null) {
     TZ = config.time.timeZone;
   } // (
