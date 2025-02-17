From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oauth2-proxy-nginx: match files in location block exactly
Date: Mon, 17 Feb 2025 16:30:10 +0000
Message-ID: <382869.patch.d149dabb5442@nixpkgs.nixlore.dev>
In-Reply-To: <382869@nixpkgs.nixlore.dev>
References: <382869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382869/commits/d149dabb544274b742df8c535ccb1ff8ca0e06e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/oauth2-proxy-nginx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/oauth2-proxy-nginx.nix b/nixos/modules/services/security/oauth2-proxy-nginx.nix
index af1878cd09dc..307d73adea3d 100644
--- a/nixos/modules/services/security/oauth2-proxy-nginx.nix
+++ b/nixos/modules/services/security/oauth2-proxy-nginx.nix
@@ -105,7 +105,7 @@ in
               add_header Set-Cookie $auth_cookie;
             '';
 
-            "/oauth2/auth" =
+            "= /oauth2/auth" =
               let
                 maybeQueryArg =
                   name: value:
