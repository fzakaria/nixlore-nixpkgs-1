From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nginxModules.lua: add version to support nix-update
Date: Fri, 29 Dec 2023 02:50:06 +0000
Message-ID: <277450.patch.7b74c252dfac@nixpkgs.nixlore.dev>
In-Reply-To: <277450@nixpkgs.nixlore.dev>
References: <277450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277450/commits/7b74c252dfacecb0b2edb4e4495bb21a5df9c896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index d3d5f8882fdf..a635ef92b25c 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -373,11 +373,13 @@ let self = {
 
   lua = rec {
     name = "lua";
+    version = "0.10.22";
+
     src = fetchFromGitHub {
       name = "lua";
       owner = "openresty";
       repo = "lua-nginx-module";
-      rev = "v0.10.22";
+      rev = "v${version}";
       sha256 = "sha256-TyeTL7/0dI2wS2eACS4sI+9tu7UpDq09aemMaklkUss=";
     };
 
