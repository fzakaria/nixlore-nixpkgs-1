From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: fix eval for 24.11 Go tooling
Date: Wed, 05 Feb 2025 11:09:51 +0000
Message-ID: <379573.patch.f4d87b4a9b43@nixpkgs.nixlore.dev>
In-Reply-To: <379573@nixpkgs.nixlore.dev>
References: <379573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379573/commits/f4d87b4a9b43dd4cac22290296025a15b9aaccda
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/tr/traefik/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 43309734f1ac..b425c7a9fe92 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -20,7 +20,7 @@ buildGo123Module rec {
 
   subPackages = [ "cmd/traefik" ];
 
-  env.CGO_ENABLED = 0;
+  CGO_ENABLED = 0;
 
   preBuild = ''
     GOOS= GOARCH= go generate
