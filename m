From: "Sam Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo.
Date: Tue, 17 Dec 2024 15:48:14 +0000
Message-ID: <365931.patch.c02bfab42761@nixpkgs.nixlore.dev>
In-Reply-To: <365931@nixpkgs.nixlore.dev>
References: <365931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365931/commits/c02bfab4276125a27981d6883a6d161916c2511b
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This typo is confusing because it seems like the assertion requires nginx to be non-null (old text: "either nginx or nginx.webServerUser is mandatory").
---
 nixos/modules/services/web-apps/matomo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 722745dbdb5d..a4bc04edf064 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -119,7 +119,7 @@ in {
 
     assertions = [ {
         assertion = cfg.nginx != null || cfg.webServerUser != null;
-        message = "Either services.matomo.nginx or services.matomo.nginx.webServerUser is mandatory";
+        message = "Either services.matomo.nginx or services.matomo.webServerUser is mandatory";
     }];
 
     users.users.${user} = {
