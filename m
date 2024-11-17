From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nginx: fix X-Forwarded-Server
Date: Sun, 17 Nov 2024 20:26:10 +0000
Message-ID: <356799.patch.f85930a955c7@nixpkgs.nixlore.dev>
In-Reply-To: <356799@nixpkgs.nixlore.dev>
References: <356799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356799/commits/f85930a955c7d4100f2a0b73636af12a2b12106d
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b5ff630a4d48..dbc6f2875d8d 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -100,7 +100,7 @@ let
     proxy_set_header        X-Forwarded-For $proxy_add_x_forwarded_for;
     proxy_set_header        X-Forwarded-Proto $scheme;
     proxy_set_header        X-Forwarded-Host $host;
-    proxy_set_header        X-Forwarded-Server $host;
+    proxy_set_header        X-Forwarded-Server $server_name;
   '';
 
   proxyCachePathConfig = concatStringsSep "\n" (mapAttrsToList (name: proxyCachePath: ''
