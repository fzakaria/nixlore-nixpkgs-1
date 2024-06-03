From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] armagetronad: use libxml2 with HTTP support
Date: Mon, 03 Jun 2024 06:59:31 +0000
Message-ID: <316823.patch.8abfb83a312c@nixpkgs.nixlore.dev>
In-Reply-To: <316823@nixpkgs.nixlore.dev>
References: <316823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316823/commits/8abfb83a312c4ded2efce4c4963532cb6a917175
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/armagetronad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
index 8f0203c1a360..1db364ce6fc8 100644
--- a/pkgs/games/armagetronad/default.nix
+++ b/pkgs/games/armagetronad/default.nix
@@ -131,7 +131,7 @@ let
       ] ++ lib.optional dedicatedServer "--enable-dedicated"
         ++ lib.optional (!dedicatedServer) "--enable-music";
 
-      buildInputs = [ libxml2 ]
+      buildInputs = lib.singleton (libxml2.override { enableHttp = true; })
         ++ (resolvedParams.extraBuildInputs or []);
 
       nativeBuildInputs = [ autoconf automake gnum4 pkg-config which python3 ]
