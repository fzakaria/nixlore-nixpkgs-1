From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grass: disable opengl support on darwin
Date: Wed, 18 Sep 2024 13:18:55 +0000
Message-ID: <342796.patch.ff2818413a25@nixpkgs.nixlore.dev>
In-Reply-To: <342796@nixpkgs.nixlore.dev>
References: <342796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342796/commits/ff2818413a256eb792ab6fda5b5d0b5994f178bc
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/grass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 4d0040215121..2e02c1d2da6a 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -5,7 +5,7 @@
 , makeWrapper
 , wrapGAppsHook3
 
-, withOpenGL ? true
+, withOpenGL ? !stdenv.isDarwin
 
 , bison
 , blas
